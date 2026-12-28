# Configure a fine-grained GitHub Personal Access Token in ~/.config/nix/nix.conf
# to raise the GitHub API rate limit for Nix flake operations from 60 to 5000 req/h.

open_browser=1
for arg in "$@"; do
  case "${arg}" in
    --no-open)
      open_browser=0
      ;;
    -h|--help)
      cat <<'EOF'
Usage: nix-gh-token [--no-open]

Opens GitHub's fine-grained personal access token creation page pre-filled for
this host (public read-only, no expiration), verifies the pasted token against
the GitHub rate-limit API, and writes it to ~/.config/nix/nix.conf with mode 600.

Options:
  --no-open   Print the GitHub URL without launching a browser
  -h, --help  Show this help message
EOF
      exit 0
      ;;
    *)
      printf 'Unknown option: %s\n' "${arg}" >&2
      exit 2
      ;;
  esac
done

host="$(uname -n)"
host="${host%%.*}"
host="${host//[^A-Za-z0-9._-]/}"
: "${host:=nix}"

# Fine-grained PAT names are capped at 40 characters by GitHub.
token_name="nix-gh-token-${host}"
token_name="${token_name:0:40}"

url="https://github.com/settings/personal-access-tokens/new?name=${token_name}&description=Public+read-only+token+for+Nix+GitHub+API+rate+limit&expires_in=none"

printf 'GitHub fine-grained token URL:\n  %s\n\n' "${url}"
printf 'Steps in GitHub:\n'
printf '  1. Keep "Repository access" on "Public repositories" (default, read-only).\n'
printf '  2. Review expiration (pre-filled as No expiration) and click "Generate token".\n'
printf '  3. Copy the generated token and paste it below.\n\n'

if [[ "${open_browser}" -eq 1 ]]; then
  if [[ "$(uname -s)" == "Darwin" ]] && command -v open >/dev/null 2>&1; then
    open "${url}" >/dev/null 2>&1 || true
  elif [[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] && command -v xdg-open >/dev/null 2>&1; then
    xdg-open "${url}" >/dev/null 2>&1 &
  fi
fi

read -r -s -p "Paste GitHub token (input hidden): " token
printf '\n'

# Strip whitespace/newlines from pasted token.
token="${token//[[:space:]]/}"
if [[ -z "${token}" ]]; then
  printf 'Error: empty token. Aborted without modifying nix.conf.\n' >&2
  exit 1
fi

printf 'Verifying token against api.github.com/rate_limit...\n'
if ! response="$(curl -fsS \
  -H "Authorization: Bearer ${token}" \
  -H "Accept: application/vnd.github+json" \
  https://api.github.com/rate_limit)"; then
  printf 'Error: GitHub rejected the token or the API request failed. Aborted.\n' >&2
  exit 1
fi

limit="$(jq -r '.resources.core.limit // 0' <<< "${response}")"
remaining="$(jq -r '.resources.core.remaining // 0' <<< "${response}")"
if (( limit < 5000 )); then
  printf 'Error: token did not grant authenticated rate limit (got %s/%s). Aborted.\n' "${remaining}" "${limit}" >&2
  exit 1
fi

conf_dir="${XDG_CONFIG_HOME:-$HOME/.config}/nix"
conf_file="${conf_dir}/nix.conf"
mkdir -p "${conf_dir}"
chmod 700 "${conf_dir}" 2>/dev/null || true

tmp=""
cleanup() {
  if [[ -n "${tmp}" ]]; then
    rm -f "${tmp}"
  fi
}
trap cleanup EXIT

umask 077
tmp="$(mktemp "${conf_dir}/nix.conf.XXXXXX")"

updated=0
if [[ -f "${conf_file}" ]]; then
  while IFS= read -r line || [[ -n "${line}" ]]; do
    if [[ "${line}" =~ ^[[:space:]]*access-tokens[[:space:]]*= ]]; then
      value="${line#*=}"
      entries=()
      read -r -a entries <<< "${value}"
      kept=()
      for entry in "${entries[@]}"; do
        if [[ "${entry}" != github.com=* ]]; then
          kept+=("${entry}")
        fi
      done
      kept+=("github.com=${token}")
      printf 'access-tokens = %s\n' "${kept[*]}" >> "${tmp}"
      updated=1
    else
      printf '%s\n' "${line}" >> "${tmp}"
    fi
  done < "${conf_file}"
fi

if [[ "${updated}" -eq 0 ]]; then
  printf 'access-tokens = github.com=%s\n' "${token}" >> "${tmp}"
fi

chmod 600 "${tmp}"
mv "${tmp}" "${conf_file}"
tmp=""

printf 'Saved GitHub access token to %s (mode 600).\n' "${conf_file}"
printf 'Verified GitHub API core quota: %s/%s remaining.\n' "${remaining}" "${limit}"

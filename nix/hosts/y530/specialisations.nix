{ ... }:

{
  specialisation = {
    gamer-nvidia.configuration = {
      imports = [ ./nvidia.nix ];
      # Write the active specialisation name to /etc/specialisation so `nh os switch`
      # preserves it automatically: https://github.com/nix-community/nh#specialisations-support
      environment.etc.specialisation.text = "gamer-nvidia";
    };
  };
}

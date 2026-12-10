{
  description = "Sarah's XPS 15 9520";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
  };

  outputs = { nixpkgs, nixos-hardware, ... }: {
    nixosConfigurations.xps = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        # Intel + NVIDIA (PRIME offload, bus IDs already set).
        # No NVIDIA GPU? Use nixos-hardware.nixosModules.dell-xps-15-9520 instead.
        nixos-hardware.nixosModules.dell-xps-15-9520-nvidia
        ./hardware-configuration.nix   # generated on the laptop, don't write by hand
        ./configuration.nix
        ./hyprland.nix
      ];
    };
  };
}

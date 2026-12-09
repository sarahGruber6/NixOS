{
  description = "bingus_laptop";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
  };

  outputs = { nixpkgs, nixos-hardware, ... }: {
    nixosConfigurations.xps = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        # i dont think i have NVIDIA gpu? use nixos-hardware.nixosModules.dell-xps-15-9520-nvidia if i do
        # nixos-hardware.nixosModules.dell-xps-15-9520-nvidia
        nixos-hardware.nixosModules.dell-xps-15-9520
        ./hardware-configuration.nix  # auto gen'd (theoretically)
        ./configuration.nix
        ./hyprland.nix
      ];
    };
  };
}

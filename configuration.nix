{ pkgs, ... }:

{
  # --- Boot (dual boot with Windows) ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 2;  # Dell's EFI partition is small
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 5;                          # time to pick Windows
  time.hardwareClockInLocalTime = true;             # keep Windows' clock correct

  # --- Basics ---
  networking.hostName = "xps";
  networking.networkmanager.enable = true;
  time.timeZone = "America/Chicago";
  i18n.defaultLocale = "en_US.UTF-8";

  # Desktop lives in hyprland.nix

  # --- Laptop hardware ---
  nixpkgs.config.allowUnfree = true;   # needed for the NVIDIA driver
  hardware.nvidia.open = true;         # RTX 30-series supports the open kernel module
  hardware.bluetooth.enable = true;
  services.fwupd.enable = true;        # Dell BIOS/firmware updates from Linux
  services.power-profiles-daemon.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # --- You ---
  users.users.sarah = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  environment.systemPackages = with pkgs; [
    git
    vim
    firefox
    wget
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  system.stateVersion = "26.11";  # set once at install, never change
}

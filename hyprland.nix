{ pkgs, ... }:

{
  # --- Hyprland + login screen ---
  programs.hyprland.enable = true;
  programs.hyprlock.enable = true;   # lock screen
  services.hypridle.enable = true;   # lock/sleep when idle

  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;

  # File pickers, screen sharing, etc.
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  # Things GNOME normally sets up behind the scenes
  services.gnome.gnome-keyring.enable = true;  # saved passwords/secrets
  services.gvfs.enable = true;                 # trash, phones, network drives in Files
  services.udisks2.enable = true;              # USB drive mounting
  programs.dconf.enable = true;                # GTK app settings
  environment.sessionVariables.NIXOS_OZONE_WL = "1";  # Electron apps (Obsidian) run native Wayland

  environment.systemPackages = with pkgs; [
    # Desktop pieces (configs live in ./dotfiles)
    waybar                  # top bar
    rofi                    # launcher, wallpaper picker, power menu
    swaynotificationcenter  # notifications + right sidebar
    awww                    # wallpaper with transitions
    matugen                 # colors from the wallpaper
    hyprpolkitagent         # password prompts for admin actions
    hyprpicker              # color picker
    networkmanagerapplet
    blueman                 # bluetooth
    pavucontrol             # audio settings
    brightnessctl
    playerctl
    hyprshot                # screenshots
    wl-clipboard
    cliphist                # clipboard history
    libnotify               # notify-send
    glib                    # gsettings (used by install.sh)

    # Look
    adw-gtk3                # GTK3 apps match GTK4 ones
    papirus-icon-theme
    bibata-cursors

    # GNOME-style apps
    kitty                   # terminal
    nautilus                # files
    gnome-text-editor
    gnome-calculator
    loupe                   # image viewer
    papers                  # PDF viewer
    file-roller             # archives
    mission-center          # system monitor
    gnome-disk-utility

    # Added later
    firefox
    obsidian
    vscode
  ];

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono   # main UI font + icons
  ];
}

{ pkgs, ... }:

{
  # hyprland & login
  programs.hyprland.enable = true;
  programs.hyprlock.enable = true;   
  services.hypridle.enable = true;   

  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;

  #fFile pickers, screen sharing, etc
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  # GNOME stuff kinda
  services.gnome.gnome-keyring.enable = true;  # passwords
  services.gvfs.enable = true;                 # trash, phones, network drives
  services.udisks2.enable = true;              # USB mounting
  programs.dconf.enable = true;                # GTK app settings
  environment.sessionVariables.NIXOS_OZONE_WL = "1";  # for electron apps (obsidian), run native Wayland

  environment.systemPackages = with pkgs; [
    # desktop stuff
    waybar              # duh
    fuzzel              # app launcher
    mako                # notifications
    hyprpaper           # duh
    hyprpolkitagent     # password prompt
    networkmanagerapplet # duh
    blueman             # bluetooth
    pavucontrol         # audio settings
    brightnessctl      
    playerctl
    hyprshot           
    wl-clipboard
    cliphist            

    # gnome apps kinda
    kitty               # terminal
    nautilus            # files
    gnome-text-editor
    gnome-calculator
    loupe               # image viewer
    papers              # PDF viewer
    file-roller         # archives
    mission-center      # system monitor
    gnome-disk-utility

    # programs
    firefox
    obsidian
  ];

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono   # icons for waybar
  ];
}

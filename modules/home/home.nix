{ config, pkgs, username, ... }:

{
  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    # Fonts
    nerd-fonts.jetbrains-mono

    # Shell tools
    tmux
    fastfetch

    # Network tools
    nmap
    ipcalc
    proton-vpn
    cifs-utils

    # Security utilities
    keepassxc

    # Cloud
    pcloud

    # Automation
    ansible

    # Search and text processing
    # yq
    # jq

    # Development tools
    vscode
    marktext
    opencode-desktop

    # Programming languages
    python3
    python3Packages.pip

    # Container tools
    podman
    podman-compose

    # 3D
    sweethome3d.application
    sweethome3d.textures-editor
    sweethome3d.furniture-editor

    # Virtualization
    virt-manager
    vagrant

    # Multimedia
    vlc
    deezer-enhanced
    rhythmbox
    kdePackages.kdenlive
    gimp

    # Office Suite
    onlyoffice-desktopeditors
    libreoffice
    evince
    xournalpp
    poppler-utils

    # Terminal emulator
    kitty
    terminator

    # Task management
    taskwarrior2

    # Other utilities
    cups
    python3Packages.virtualenv

  ];

}

{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Networking
  networking.hostName = "jix";
  networking.networkmanager.enable = true;

  # Time and locale
  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_US.UTF-8";

  # Desktop environment
  programs.sway.enable = true;
  services.displayManager.ly = {
    enable = true;
    settings = {
      session_log = null;
    };
  };

  # Audio
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
  };
  security.rtkit.enable = true;

  # Input
  services.libinput.enable = true;

  # User
  users.users.idli = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
  };

  # System packages
  environment.systemPackages = with pkgs; [
    # Desktop
    kitty
    wofi
    brave-origin

    # Editor
    neovim
    zed-editor

    # Development
    git
    nil
    nixd
    gcc
    gnumake
    cargo
    rustc

    # Tree-sitter
    tree-sitter

    # CLI utilities
    wget
    curl
    ripgrep
    fd
    tree
    eza
    bat
    fzf
    zoxide

    gh

    # File utilities
    unzip
    zip
  ];

  # Fonts
  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      noto-fonts
      noto-fonts-color-emoji
      liberation_ttf

      maple-mono.NF
    ];
  };

  # Nix settings
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
  };

  # State version
  system.stateVersion = "26.11";
}

{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Bootloader
  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 3;
    };

    efi.canTouchEfiVariables = true;
  };

  # Networking
  networking = {
    hostName = "jix";
    networkmanager.enable = true;
  };

  # Locale
  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_US.UTF-8";

  # Desktop: Hyprland
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  services.displayManager.ly.enable = true;

  # Wayland support for Electron/Chromium apps
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # AppImage support
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # Secret Service / GNOME Keyring
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.ly.enableGnomeKeyring = true;

  # Audio
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
  };

  security.rtkit.enable = true;
  services.libinput.enable = true;

  # Git
  programs.git = {
    enable = true;
    config = {
      init.defaultBranch = "main";
      user.name = "idli";
      user.email = "idlidev69@gmail.com";
    };
  };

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
    rofi
    swaynotificationcenter
    libnotify
    brave-origin

    # Editors
    neovim
    zed-editor

    # Nix development
    nil
    nixd
    emmylua-ls

    # Rust development
    cargo
    rustc
    gcc
    gnumake

    # Treesitter
    tree-sitter

    # CLI
    gh
    wget
    curl
    ripgrep
    fd
    eza
    bat
    fzf
    zoxide
    tree

    # Archives
    zip
    unzip

    # Secret Service
    libsecret

    # Applications
    telegram-desktop

    ytfzf
    mpv
    yt-dlp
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

  # Automatic garbage collection
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # State version
  system.stateVersion = "26.11";
}

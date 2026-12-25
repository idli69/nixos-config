{ pkgs, ... }:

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

  # Locale
  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_US.UTF-8";

  # Desktop
  programs.sway.enable = true;
  services.displayManager.ly.enable = true;

  # Audio
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
  };

  security.rtkit.enable = true;
  services.libinput.enable = true;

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

  # Packages
  environment.systemPackages = with pkgs; [
    # Desktop
    kitty
    wofi
    brave-origin

    # Editors
    neovim
    zed-editor

    # Nix development
    nil
    nixd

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

  # Nix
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

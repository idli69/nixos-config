{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Boot
  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 3;
    };
    efi.canTouchEfiVariables = true;
  };
  boot.tmp.cleanOnBoot = true;

  # Hardware (Celeron N4020, 4GB, eMMC)
  hardware.enableRedistributableFirmware = true;
  hardware.graphics = {
    enable = true;
    extraPackages = [ pkgs.intel-media-driver ];
  };
  zramSwap.enable = true;
  services.fstrim.enable = true;
  services.fwupd.enable = true;
  services.thermald.enable = true;
  services.power-profiles-daemon.enable = true;
  services.journald.extraConfig = "SystemMaxUse=100M";

  # Networking
  networking = {
    hostName = "jix";
    networkmanager.enable = true;
  };

  # Locale
  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_US.UTF-8";

  # Desktop
  services.displayManager.ly.enable = true;
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    extraPackages = with pkgs; [
      fuzzel
      mako
      grim
      slurp
      wl-clipboard
      cliphist
      swaylock
      swaybg
      brightnessctl
      libnotify
    ];
  };

  # Files
  programs.thunar.enable = true;
  services.gvfs.enable = true;

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  services.blueman.enable = true;

  # Audio
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
  };

  # Keyring
  programs.dconf.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.ly.enableGnomeKeyring = true;

  # Shell and tools
  programs.fish.enable = true;
  programs.zoxide.enable = true;
  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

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
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
  };

  # Packages
  environment.systemPackages = with pkgs; [
    # Apps
    kitty
    brave-origin
    kdePackages.okular
    telegram-desktop
    mpv
    yt-dlp
    ytfzf
    pavucontrol
    rclone

    # Look
    papirus-icon-theme
    bibata-cursors

    # Coding
    nixd
    nixfmt
    emmylua-ls

    # CLI
    gh
    wget
    curl
    eza
    fzf
    ripgrep
    fd
    zip
    unzip
  ];

  # Fonts
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    liberation_ttf
    inter
    maple-mono.NF
  ];

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    XCURSOR_THEME = "Bibata-Modern-Ice";
    XCURSOR_SIZE = "24";
  };

  # Nix
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
  };
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  system.stateVersion = "26.11";
}

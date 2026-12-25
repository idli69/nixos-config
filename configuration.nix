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

  # Networking
  networking = {
    hostName = "jix";
    networkmanager.enable = true;
  };

  # Locale
  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_US.UTF-8";

  # Budgie Desktop
  services.desktopManager.budgie.enable = true;
  services.displayManager.ly.enable = true;

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  services.blueman.enable = true;

  # Audio
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
  };
  security.rtkit.enable = true;
  services.libinput.enable = true;

  # Authentication
  programs.dconf.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.lightdm.enableGnomeKeyring = true;

  # AppImage
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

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

  # Packages
  environment.systemPackages = with pkgs; [
    # Terminal
    kitty

    # Browser
    brave-origin

    # Appearance
    papirus-icon-theme
    bibata-cursors
    nwg-look

    # Audio
    pavucontrol

    # Bluetooth
    blueman

    # Editors
    neovim
    zed-editor

    # Nix Development
    nil
    nixd
    emmylua-ls

    # CLI Utilities
    gh
    wget
    curl
    eza
    fzf
    zoxide

    # Archives
    zip
    unzip

    # Applications
    telegram-desktop
    mpv
    yt-dlp
    ytfzf
  ];

  # Fonts
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    liberation_ttf
    inter
    maple-mono.NF
  ];

  # Cursor
  environment.sessionVariables = {
    XCURSOR_THEME = "Bibata-Modern-Ice";
    XCURSOR_SIZE = "24";
  };

  # Nix Settings
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    auto-optimise-store = true;
  };

  # Garbage Collection
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # State Version
  system.stateVersion = "26.11";
}

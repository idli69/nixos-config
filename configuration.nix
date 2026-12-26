{ pkgs, ... }: {
  system.stateVersion = "26.11";
  imports = [
    ./hardware-configuration.nix
  ];

  # Boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 3;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.tmp.cleanOnBoot = true;

  # Wi-Fi/Bluetooth chip fix (RTL8821CE)
  boot.kernelParams = [ "btusb.enable_autosuspend=n" ];
  boot.extraModprobeConfig = ''
    options rtw88_core disable_lps_deep=y
    options rtw88_pci disable_aspm=y
  '';
  networking.networkmanager.wifi.powersave = false;

  # Hardware
  hardware.enableRedistributableFirmware = true;
  hardware.graphics.enable = true;
  hardware.graphics.extraPackages = [ pkgs.intel-media-driver ];

  zramSwap.enable = true;
  services.fstrim.enable = true;
  services.fwupd.enable = true;
  services.thermald.enable = true;
  services.power-profiles-daemon.enable = true;
  services.journald.settings.Journal.SystemMaxUse = "100M";

  # Network and locale
  networking.hostName = "jix";
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_US.UTF-8";

  # Bluetooth and audio
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;

    # Don't switch to low-quality mode when the mic opens
    wireplumber.extraConfig."51-bluez" = {
      "wireplumber.settings" = {
        "bluetooth.autoswitch-to-headset-profile" = false;
      };
    };
  };

  # Desktop
  services.displayManager.ly.enable = true;
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    extraPackages = with pkgs; [
      brightnessctl
      cliphist
      fuzzel
      grim
      libnotify
      mako
      networkmanagerapplet
      slurp
      swaybg
      swaylock
      waybar
      wl-clipboard
    ];
  };

  programs.thunar.enable = true;
  services.gvfs.enable = true;

  programs.dconf.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.ly.enableGnomeKeyring = true;

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    XCURSOR_THEME = "Bibata-Classic-Ice";
    XCURSOR_SIZE = "24";
  };

  # User and shell
  users.users.idli = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
  };
  programs.fish.enable = true;
  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
    flags = [ "--cmd cd" ];
  };
  programs.neovim.enable = true;
  programs.neovim.defaultEditor = true;

  programs.git = {
    enable = true;
    config = {
      init.defaultBranch = "main";
      user.name = "idli";
      user.email = "idlidev69@gmail.com";
    };
  };

  # Packages
  environment.systemPackages = with pkgs; [
    # Apps
    brave-origin
    kdePackages.okular
    kitty
    mpv
    pavucontrol
    rclone
    telegram-desktop
    yt-dlp
    ytfzf
    zed-editor

    # Look
    bibata-cursors
    papirus-icon-theme

    # Coding
    emmylua-ls
    nil
    nixd

    # CLI
    curl
    eza
    fd
    fzf
    gh
    ripgrep
    unzip
    wget
    zip
  ];

  fonts.packages = with pkgs; [
    inter
    liberation_ttf
    maple-mono.NF
    noto-fonts
    noto-fonts-color-emoji
  ];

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
}

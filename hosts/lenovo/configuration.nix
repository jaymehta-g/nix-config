{
  inputs,
  config,
  pkgs,
  unstable,
  system,
  ...
}:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];
  # Enable flakes
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Deep sleep
  boot.kernelParams = [ "mem_sleep_default=deep" ];
  powerManagement.enable = true;

  # empty /tmp
  boot.tmp.cleanOnBoot = true;

  networking.hostName = "lenovo"; # Define your hostname.

  # Enable networking
  networking = {
    # resolvconf.enable = false;
    networkmanager = {
      enable = true;
      # insertNameservers = [
      #   "9.9.9.9"
      #   "1.1.1.1"
      # ];
    };
    firewall.enable = false;
  };

  # Set your time zone.
  services.automatic-timezoned.enable = true;

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable bluetooth
  hardware.bluetooth.enable = true; # enables support for Bluetooth
  hardware.bluetooth.powerOnBoot = true; # powers up the default Bluetooth controller on boot

  # possible bluetooth driver fix
  hardware.enableAllFirmware = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  users.groups.nix-manager = { };
  users.users.jay = {
    isNormalUser = true;
    description = "jay";
    extraGroups = [
      "networkmanager"
      "wheel"
      "nix-manager"
      "docker"
    ];
  };

  # Pick DE
  # mods.kde-plasma.enable = true;
  # mods.gnome-desktop.enable = true;
  mods.niri.enable = true;

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Allow running executables
  programs.nix-ld = {
    enable = true;
    libraries = (pkgs.steam-run.args.multiPkgs pkgs) ++ [
      pkgs.libGL
      pkgs.SDL2
    ];
  };

  # Install packages globally
  environment.systemPackages = with pkgs; [
    gitg
    gh
    gnumake
    nh
    # TODO move these to their own modules eventually:
    p7zip
    ffmpeg_7
    obs-studio
    vlc
    spotify
    gimp
    libreoffice-still
    xed-editor
    libnotify
    zoom-us
    xdg-desktop-portal
    powertop
    wl-clipboard
    anki
    trash-cli
    qbittorrent
    nushell
    pv
  ];

  # phone usb files
  services.gvfs.enable = true;

  # tablet
  hardware.opentabletdriver.enable = true;

  mods = {
    development.enable = true;
    neovim.enable = true;
    ssh.enable = true;
    social.enable = true;
    normcap.enable = true;
    custom-fonts.enable = true;
    obsidian.enable = true;
    flatpak.enable = true; # surfshark
    gaming = {
      enable = true;
      minecraft.enable = true;
    };
    pi-agent.enable = true;
    virtualbox.enable = true;
    wireshark.enable = true;
    # zerotier.enable = true;
    # avahi.enable = true;
    fish.enable = true;
  };

  # gc
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
    persistent = true;
  };
  nix.optimise = {
    automatic = true;
    dates = "weekly";
    persistent = true;
  };
  boot.loader.systemd-boot.configurationLimit = 3;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.05"; # Did you read the comment?

}

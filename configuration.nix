{ pkgs, ... }:

{
  system.stateVersion = "26.11"; # Set once at install; don't bump on upgrades.

  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
  };
  nixpkgs.config.allowUnfree = true;

  # ---- Boot ----------------------------------------------------------------
  boot.loader = {
    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev";
      configurationLimit = 10; # /boot is 1 GiB
    };
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot";
    };
  };
  boot.kernelPackages = pkgs.linuxPackages_6_18;
  # From /etc/default/grub. zswap is off because zram is used instead.
  boot.consoleLogLevel = 3;
  boot.kernelParams = [
    "quiet"
    "zswap.enabled=0"
  ];

  # Merged with the entry in hardware-configuration.nix.
  fileSystems."/".options = [ "compress=zstd:3" ];

  zramSwap = {
    enable = true;
    # zram-generator defaults: half of RAM, up to 4 GiB, swap priority 100.
    memoryPercent = 50;
    memoryMax = 4 * 1024 * 1024 * 1024;
    priority = 100;
  };

  # ---- Locale and console --------------------------------------------------
  time.timeZone = "America/Los_Angeles";
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    earlySetup = true;
    keyMap = "us";
    packages = [ pkgs.terminus_font ];
    font = "${pkgs.terminus_font}/share/consolefonts/ter-132n.psf.gz";
  };
  services.xserver.xkb = {
    layout = "us";
    model = "pc105+inet";
    options = "terminate:ctrl_alt_bksp";
  };

  # ---- Networking ----------------------------------------------------------
  networking = {
    hostName = "alexrichter-nixos";
    networkmanager.enable = true;
  };

  # ---- User ----------------------------------------------------------------
  users.users.arichter = {
    isNormalUser = true;
    uid = 1000;
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker"
      "libvirtd"
      "lp"
      "dialout" # Arch calls this "uucp"
    ];
  };

  services.getty = {
    autologinUser = "arichter";
    autologinOnce = true;
  };

  programs.zsh = {
    enable = true;
    # zshrc already runs compinit and sets the prompt
    enableGlobalCompInit = false;
    promptInit = "";
  };

  # ---- Desktop -------------------------------------------------------------
  programs.hyprland.enable = true;
  # hypridle and hyprlock are installed in home.nix and started by the hyprland cfg
  security.pam.services.hyprlock = { };
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  programs.dconf.enable = true;
  services.gnome.gnome-keyring.enable = true;
  services.gvfs.enable = true;
  programs.xfconf.enable = true; # lets Thunar save its settings
  programs.thunar = {
    enable = true;
    plugins = [ pkgs.thunar-volman ];
  };

  fonts.packages = with pkgs; [
    charis
    dejavu_fonts
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    open-sans
    terminus_font
  ];

  # ---- Hardware services ---------------------------------------------------
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;
  services.printing = {
    enable = true;
    drivers = [ pkgs.hplip ];
  };

  # ---- Applications that need system integration ---------------------------
  services.flatpak.enable = true;
  programs.firefox.enable = true;
  programs.steam = {
    enable = true;
    protontricks.enable = true;
  };
  programs.java = {
    enable = true;
    package = pkgs.jdk25;
  };
  # Runs prebuilt Linux binaries (ghcup, Mason, pnpm downloads, and so on).
  programs.nix-ld.enable = true;

  environment.systemPackages = with pkgs; [
    btrfs-progs
    efibootmgr
    git
    wget
  ];
}

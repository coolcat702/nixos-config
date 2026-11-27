{
  config,
  lib,
  pkgs,
  ...
}:

let
  # This repo must live here for the dotfile links to resolve.
  dotfiles = "${config.home.homeDirectory}/nixos-config/dotfiles";

  # Each path is linked only if it exists under ./dotfiles (and is `git add`ed).
  # The links point at the working copy, so edits apply without a rebuild.
  managed = [
    ".zshrc"
    ".config/hypr"
    ".config/kitty"
    ".config/nvim"
    ".config/walker"
    ".config/waybar"
    ".config/swaync"
    ".config/elephant"
    ".mozilla/firefox/n33j4yp8.default/chrome"
  ];
  present = lib.filter (p: builtins.pathExists (./dotfiles + "/${p}")) managed;
in
{
  home.stateVersion = "26.11";

  home.file = lib.genAttrs present (p: {
    source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${p}";
  });

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };

  home.packages = with pkgs; [
    # desktop stuff
    bibata-cursors
    brightnessctl
    elephant
    (callPackage ./pkgs/lizzy/package.nix { }) # Waybar media module
    libnotify
    playerctl
    grim
    hypridle
    hyprlock
    kitty
    networkmanagerapplet
    nwg-look
    pavucontrol
    pipewire.jack # run JACK apps with `pw-jack <program>`
    slurp
    swaybg
    swaynotificationcenter
    walker
    waybar
    wl-clip-persist
    wl-clipboard

    # shell stuff
    acpi
    bat
    btop
    cava
    chafa
    cmatrix
    cowsay
    fastfetch
    fd
    figlet
    fzf
    gh
    imagemagick
    lazygit
    lolcat
    kalker
    pastel
    pay-respects # replace thefuck
    qrencode
    ripgrep
    tldr
    tree
    unzip
    zip

    # hardware/network stuff
    dmidecode
    dnslookup
    dnsmasq
    iptables
    mesa-demos
    netcat-openbsd
    nmap
    nvtopPackages.full
    pulseaudio # for pactl; PipeWire is still the sound server
    ser2net
    sshfs
    traceroute
    tzupdate
    vulkan-tools
    bridge-utils

    # dev stuff
    neovim
    tree-sitter
    stylua
    prettier # used by conform.nvim
    ccls
    astyle
    gcc
    gnumake
    pkg-config
    autoconf
    automake
    libtool
    gnum4
    gnupatch
    nasm
    nodejs
    pnpm
    deno
    typescript
    tailwindcss_4
    (python3.withPackages (ps: [
      ps.matplotlib
      ps.pip
    ]))
    rustup
    rust-script
    trunk
    ghc
    cabal-install
    haskell-language-server
    haskellPackages.hoogle

    # document stuff
    (texlive.withPackages (ps: [
      ps.scheme-basic
      ps.collection-binextra
    ]))
    tectonic
    charis
    tex-fmt
    bdf2psf
    (zathura.override { plugins = [ zathuraPkgs.zathura_pdf_poppler ]; })

    # media stuff
    gimp
    inkscape
    musescore
    vlc
    spotify-player

    # game stuff
    atlauncher
    openrct2
    protonup-qt
    wineWow64Packages.stable
    winetricks
  ];
}

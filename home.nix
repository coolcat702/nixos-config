{
  config,
  lib,
  pkgs,
  ...
}:

let
  # This repo must live here for the dotfile links to resolve.
  dotfiles = "${config.home.homeDirectory}/nixos-config/dotfiles";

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

  present = lib.filter
    (p: builtins.pathExists (./dotfiles + "/${p}"))
    managed;

in
{
  home.stateVersion = "26.11";

  # dotfiles
  home.file = lib.genAttrs present (p: {
    source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${p}";
  });

  # XDG dirs
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };

  # default dev env
  home.sessionVariables = {
    CC = "${pkgs.llvmPackages_22.clang}/bin/clang";
    CXX = "${pkgs.llvmPackages_22.clang}/bin/clang++";
    AR = "${pkgs.llvmPackages_22.llvm}/bin/llvm-ar";
    RANLIB = "${pkgs.llvmPackages_22.llvm}/bin/llvm-ranlib";

    # Suppress harmless Clang warnings from Nix compiler wrapper flags
    NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument";

    LLVM_SYS_221_PREFIX = "${pkgs.llvmPackages_22.llvm.dev}";

    LIBRARY_PATH = lib.makeLibraryPath [
      pkgs.libffi
      pkgs.zlib
      pkgs.libxml2
      pkgs.stdenv.cc.cc.lib
    ];

    LD_LIBRARY_PATH = lib.makeLibraryPath [
      pkgs.libffi
      pkgs.zlib
      pkgs.libxml2
    ];

    CPATH = lib.makeIncludePath [
      pkgs.libffi.dev
      pkgs.zlib.dev
      pkgs.libxml2.dev
    ];
  };

  home.packages = with pkgs; [

    # desktop
    bibata-cursors
    brightnessctl
    elephant
    (callPackage ./pkgs/lizzy/package.nix { })
    libnotify
    playerctl
    grim
    hypridle
    hyprlock
    kitty
    networkmanagerapplet
    nwg-look
    pavucontrol
    pipewire.jack
    slurp
    swaybg
    swaynotificationcenter
    walker
    waybar
    wl-clip-persist
    wl-clipboard

    # shell utils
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
    pay-respects
    qrencode
    ripgrep
    tldr
    tree
    unzip
    zip

    # hardware / networking
    dmidecode
    dnslookup
    dnsmasq
    iptables
    mesa-demos
    netcat-openbsd
    nmap
    nvtopPackages.full
    pulseaudio
    ser2net
    sshfs
    traceroute
    tzupdate
    vulkan-tools
    bridge-utils

    # editors
    neovim
    tree-sitter
    stylua
    prettier
    ccls
    astyle

    # c / cxx
    llvmPackages_22.clang
    llvmPackages_22.lld
    llvmPackages_22.llvm
    llvmPackages_22.llvm.dev

    gcc.cc.lib

    gnumake
    cmake
    ninja

    pkg-config
    autoconf
    automake
    libtool
    gnum4
    gnupatch
    nasm

    # native dev libs
    glibc.dev
    libffi
    zlib
    libxml2
    ncurses
    raylib


    # js / ts
    nodejs
    pnpm
    deno
    typescript
    tailwindcss_4

    # python
    (python3.withPackages (ps: [
      ps.matplotlib
      ps.pip
    ]))

    # rust
    rustup
    rust-script
    trunk

    # haskell
    ghc
    cabal-install
    haskell-language-server
    haskellPackages.hoogle

    # docs
    (texlive.withPackages (ps: [
      ps.scheme-basic
      ps.collection-binextra
    ]))

    tectonic
    charis
    tex-fmt
    bdf2psf

    (zathura.override {
      plugins = [ zathuraPkgs.zathura_pdf_poppler ];
    })

    # media
    gimp
    inkscape
    musescore
    vlc
    spotify-player

    # games
    (callPackage ./pkgs/atlauncher/package.nix { })
    openrct2
    protonup-qt
    wineWow64Packages.stable
    winetricks
  ];
}

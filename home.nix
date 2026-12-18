{
  config,
  pkgs,
  inputs,
  ...
}: {
  home.username = "fil";
  home.homeDirectory = "/home/fil";
  home.stateVersion = "26.05";
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.posy-cursors;
    name = "Posy_Cursor_Mono_Black";
    size = 24;
  };
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "image/jpeg" = [ "qimgv.desktop" ];
      "image/png" = [ "qimgv.desktop" ];
      "image/gif" = [ "qimgv.desktop" ];
      "image/webp" = [ "qimgv.desktop" ];
      "image/bmp" = [ "qimgv.desktop" ];
      "image/svg+xml" = [ "qimgv.desktop" ];
    };
  };
  #imports
  imports = [
    ./modules/terminal.nix
    ./modules/niri.nix
    ./modules/file-manager.nix
    ./modules/git.nix
    ./modules/services.nix
    ./modules/noctalia.nix
    ./modules/zen.nix
    ./modules/nvf.nix
  ];

  #packages
  home.packages = with pkgs; [
    #useful stuff
    wev
    qimgv
    brightnessctl
    playerctl
    usbutils
    unzip
    libreoffice-stable
    gparted
    udisks2
    feishin
    qbittorrent
    p7zip
    gale
    pixelorama
    protontricks
    obs-studio
    nwg-look
    opencode
    tree-sitter
    qt6Packages.qt6ct
    whitesur-icon-theme
    kdePackages.qtstyleplugin-kvantum
    jre25_minimal
    inputs.prism-launcher.packages.${pkgs.stdenv.hostPlatform.system}.default
    #nix lang
    nixd
    alejandra
    inputs.uwu-colors.packages.${pkgs.stdenv.hostPlatform.system}.default
    #c
    clang-tools
    gnumake
    clang
    lldb
    #python
    python314
    python314Packages.virtualenv
    python314Packages.pip
    python314Packages.numpy
    python314Packages.onnx
    python314Packages.onnxruntime
    python314Packages.pillow
    jq
    #rust
    rustup
    #quickshell stuff
    qt6.qtdeclarative
    #messanger
    mumble
    nheko
    #wine
    winetricks
    wine
    #small stuff
    lsd
    bat
    ripgrep
    fd
    btop
    dysk
    #gaming
    osu-lazer-bin
 ];
}

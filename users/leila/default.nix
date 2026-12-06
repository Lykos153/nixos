{
  lib,
  pkgs,
  ...
}: {
  booq.full.enable = true;

  booq.gui.enable = true;
  booq.gui.xmonad.enable = false;
  booq.pass.enable = lib.mkForce false;

  programs.git.settings.user.email = "leila@booq.org";
  programs.git.settings.user.name = "Leila Höll";

  nixpkgs.config.allowUnfree = true;

  home.keyboard.layout = "de";

  programs.home-manager.enable = true;
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
  services.gnome-keyring.enable = true;

  programs.zellij.enable = true;
  programs.bat = {
    enable = true;
    config = {
      tabs = "4";
    };
  };

  home.packages = with pkgs; [
    android-file-transfer

    gedit
    file-roller
    feh # image viewer
    darktable
    solaar # TODO udev rules https://search.nixos.org/packages?channel=unstable&show=solaar&from=0&size=50&sort=relevance&type=packages&query=solaar
    clementine
    (qgis-ltr.override {
      extraPythonPackages = ps: [
        ps.pandas
      ];
    })

    telegram-desktop # telegram
    signal-desktop #signal
    # unfree
    zoom-us
    spotify
    gitkraken
    playonlinux
    morgen
  ];

  imports = [
    ./default-apps.nix
    ./state-version.nix
  ];
}

{
  config,
  pkgs,
  lib,
  ...
}:
with builtins; {
  imports =
    map (n: "${./.}/${n}") (filter (n: lib.hasSuffix ".nix" n && n != "default.nix") (attrNames (readDir ./.)));
  config = lib.mkIf config.booq.gui.enable {
    home.packages = with pkgs; [
      gajim
      element-desktop
      fractal
      pavucontrol
      libreoffice
      nomacs
      kdePackages.okular
      vlc
      system-config-printer
      wireshark
      cb
      feh
    ];
    xdg.mimeApps.defaultApplications = {
      "application/pdf" = "okularApplication_pdf.desktop";
      "inode/directory" = "thunar.desktop";
    };
  };
}

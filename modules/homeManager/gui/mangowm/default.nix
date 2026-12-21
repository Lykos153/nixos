{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.booq.gui.mangowm;
in {
  options.booq.gui.mangowm.enable = lib.mkEnableOption "mangowm";
  config = lib.mkIf cfg.enable {
    booq.gui.enable = true;
    booq.gui.wayland.enable = true;
    wayland.windowManager.mango = {
      enable = true;
      package = pkgs.mango;
      settings = {
        source = ["./config.toml"];
      };
    };
    booq.gui.noctalia.enable = true;
    programs.noctalia.settings = {
      bar.default = {
        shadow = false;
        contact_shadow = false;
      };
      dock.shadow = false;
      shell.panel.shadow = false;
    };
    xdg.configFile = lib.mapAttrs' (n: _: {
      name = "mango/${n}";
      value = {
        source =
          if config.booq.mutableFlakeDir != null
          then
            config.lib.file.mkOutOfStoreSymlink
            "${config.booq.mutableFlakeDir}/modules/homeManager/gui/mangowm/config/${n}"
          else ./config + "/${n}";
      };
    }) (lib.readDir ./config);
    home.packages = with pkgs; [
      rofi
      libnotify
      foot
      wlr-utils
    ];
  };
}

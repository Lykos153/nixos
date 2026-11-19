{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.booq.gui.safeeyes;
in {
  options.booq.gui.safeeyes.enable = lib.mkEnableOption "safeeyes";
  config = lib.mkIf cfg.enable {
    services.safeeyes = {
      enable = true;
      package = pkgs.safeeyes.overridePythonAttrs (prev: {
        dependencies =
          (prev.dependencies or [])
          ++ prev.optional-dependencies.healthstats
          ++ prev.optional-dependencies.wayland;
      });
    };
  };
}

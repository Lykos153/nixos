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
        postPatch = assert prev.version == "3.5.0";
          (prev.postPatch or "")
          + ''
            substituteInPlace safeeyes/plugins/smartpause/ext_idle_notify.py \
              --replace-fail "from pywayland.protocol.wayland.wl_seat import WlSeat" \
                             "from pywayland.protocol.wayland import WlSeat"
          '';
      });
    };
  };
}

{
  lib,
  config,
  ...
}: let
  cfg = config.booq.gaming;
in {
  options.booq.gaming.enable = lib.mkOption {
    default = false;
    type = lib.types.bool;
  };
  options.booq.gaming.steamFrameSupport = lib.mkOption {
    default = false;
    type = lib.types.bool;
  };
  config = lib.mkIf cfg.enable {
    booq.lib.allowUnfreePackages = [
      "steam(-.*)?"
    ];

    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
    };

    hardware = lib.optionalAttrs cfg.steamFrameSupport {enableRedistributableFirmware = true;};

    # set country code for 6 GHz wifi
    boot.extraModprobeConfig = lib.optionalString cfg.steamFrameSupport ''
      options cfg80211 ieee80211_regdom=DE
    '';
  };
}

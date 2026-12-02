{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.booq.gui.noctalia;
in {
  options.booq.gui.noctalia.enable = lib.mkEnableOption "noctalia";
  config = lib.mkIf cfg.enable {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      settings = {
        bar.default = {
          start = [
            "launcher"
            "workspaces"
          ];
          center = [
            "clock"
          ];
          end = [
            "media"
            "tray"
            "notifications"
            "clipboard"
            "network"
            "bluetooth"
            "input_volume"
            "volume"
            "brightness"
            "battery"
            "control-center"
            "session"
          ];
          position = "top";
          thickness = 25;
          monitor."Samsung Electric Company C49J89x HNTR600175".margin_ends = "25%";
          monitor."eDP-1".position = "bottom";
        };
        idle = {
          pre_action_fade_seconds = 30;
          behavior_order = [
            "lock"
            "screen-off"
            "lock-and-suspend"
          ];
          behavior = {
            lock = {
              action = "lock";
              enabled = true;
              timeout = 600.0;
            };
            lock-and-suspend = {
              action = "lock_and_suspend";
              enabled = true;
              timeout = 900.0;
            };
            screen-off = {
              action = "screen_off";
              enabled = true;
              timeout = 660.0;
            };
          };
        };
        nightlight.enabled = true;
        shell.clipboard_auto_paste = "off";
        control_center.calendar.show_week_numbers = true;
        widget = {
          clock.format = "%H:%M %e. %b %y (KW%V)";
          media = {
            hide_when_no_media = true;
            show_progress = true;
          };
        };
      };
    };
    services = {
      network-manager-applet.enable = lib.mkForce false;
      blueman-applet.enable = lib.mkForce false;
      pasystray.enable = lib.mkForce false;
      gammastep.enable = lib.mkForce false;
      cbatticon.enable = lib.mkForce false;
      caffeine.enable = lib.mkForce false;
    };
  };
}

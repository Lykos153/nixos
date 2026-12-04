{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.booq.gui;
in {
  options.booq.gui = {
    enable = lib.mkEnableOption "gui";
  };
  config = lib.mkIf cfg.enable {
    xdg.portal = {
      enable = true;
      wlr = {
        enable = true;
        settings.screencast = {
          chooser_type = "simple";
          chooser_cmd = "${pkgs.wlr-utils}/bin/wlr-chooser";
        };
      };
    };
    systemd.user.services.wlr-overlayd = {
      description = "wlr-overlayd — overlay daemon for wlr-switcher and wlr-chooser (wlroots)";
      documentation = ["https://github.com/sjourdois/wlr-utils"];

      partOf = ["graphical-session.target"];
      after = ["graphical-session.target"];
      requisite = ["graphical-session.target"];
      wantedBy = ["graphical-session.target"];

      script = "${pkgs.wlr-utils}/bin/wlr-overlayd";

      serviceConfig = {
        Type = "simple";
        SyslogIdentifier = "wlr-overlayd";
        Restart = "on-failure";
        RestartSec = "2";
      };
    };

    programs.mango.enable = true;

    # GTK themes.
    #See https://www.reddit.com/r/NixOS/comments/b255k5/home_manager_cannot_set_gnome_themes/
    programs.dconf.enable = true;

    services.tumbler.enable = true;
    # https://unix.stackexchange.com/questions/344402/how-to-unlock-gnome-keyring-automatically-in-nixos
    services.gnome.gnome-keyring.enable = false;

    # maybe needed for pass-secret-service?
    # systemd.tmpfiles.rules = [
    #   "L+ /var/lib/dbus/machine-id - - - - /etc/machine-id"
    # ];

    environment.pathsToLink = ["/libexec"]; # links /libexec from derivations to /run/current-system/sw
    services.xserver.displayManager.startx.enable = true;

    services.libinput = {
      enable = true;

      touchpad = {
        naturalScrolling = true;
      };
    };

    services.xserver = {
      enable = true;

      # FIX for X Error of failed request: BadMatch (invalid parameter attributes)
      # when changing the layout via arandr/xrandr
      # https://www.reddit.com/r/NixOS/comments/v9r84l/issue_adding_new_mode_with_xrandr_badmatch/
      monitorSection = ''
        Modeline "1920x1080_143.98" 451.65 1920 2080 2296 2672 1080 1081 1084 1174 -HSync +Vsync
        Modeline "1280x960_143.98" 266.96 1280 1384 1528 1776 960 961 964 1044 -HSync +Vsync
      '';
      deviceSection = ''
        Option "ModeValidation" "AllowNonEdidModes"
      '';
      # ENDFIX

      desktopManager = {
        xterm.enable = false;
      };
    };
    programs.i3lock.enable = true;
    programs.thunar = {
      enable = true;
      plugins = with pkgs; [thunar-archive-plugin thunar-volman];
    };
  };
}

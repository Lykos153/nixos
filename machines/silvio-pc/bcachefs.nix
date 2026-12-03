{
  config,
  lib,
  pkgs,
  utils,
  ...
}: {
  # boot.kernelPackages = lib.mkForce (pkgs.linuxPackagesFor pkgs.linux_bcachefs);

  # prompt for password after early modeset
  boot.initrd.systemd.services."unlock-bcachefs-${utils.escapeSystemdPath "/bcachefs"}" = {
    requires = ["systemd-modules-load.service"];
    after = ["systemd-modules-load.service"];
  };

  fileSystems."/bcachefs" = {
    device = "UUID=677cf0a7-1abe-4ce3-876c-2ca63301229d";
    fsType = "bcachefs";
    options = ["rebalance_enabled=0"];
    neededForBoot = true;
  };
  # specialisation.fsck.configuration.fileSystems."/bcachefs".options = ["fsck" "fix_errors"];
  # specialisation.upgrade.configuration.fileSystems."/bcachefs".options = ["fsck" "version_upgrade=incompatible"];
  # specialisation.very_degraded.configuration.fileSystems."/bcachefs".options = ["very_degraded" "verbose"];

  systemd.services.bcachefs-snapshot-home = {
    description = "Create a snapshot of the home subvolume";
    after = [
      "bcachefs.mount"
    ];
    serviceConfig.Type = "oneshot";

    path = with pkgs; [
      bcachefs-tools
      coreutils
    ];
    script = ''
      set -x
      bcachefs subvolume snapshot /bcachefs/home "/bcachefs/snapshots/home.$(date '+%Y-%m-%d.%H%M')" -r
    '';
  };

  systemd.timers.bcachefs-snapshot-home = {
    timerConfig = {
      OnCalendar = "daily";
      RandomizedDelaySec = 3600;
      Persistent = true;
      Unit = config.systemd.services.bcachefs-snapshot-home.name;
    };
  };
}

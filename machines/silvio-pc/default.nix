{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}: {
  booq = {
    full.enable = true;
    dotool.users = ["silvio" "sa"];
    securityKeys.enable = true;
    gaming.enable = true;
    gaming.steamFrameSupport = true;
    impermanence.enable = true;
    impermanence.persistRoot = "/nix/persist";
    audio.backend = "pipewire";
    nix-ld.enable = true;
    lix.enable = false; # does not support shallow clones
    networking.networkmanager = true;

    gnome.enable = false;
    plasma.enable = true;
    ccache.enable = true;
  };

  # as long as /nix/store has data_replicas=1 or until https://github.com/koverstreet/bcachefs-tools/issues/1072 is resolved
  nix.settings.auto-optimise-store = lib.mkForce false;

  services.displayManager.noctalia-greeter.enable = true;

  hardware.logitech.wireless.enable = true;
  programs.solaar.enable = true;

  # performance
  boot.kernelParams = ["preempt=full"];
  services.system76-scheduler.enable = true;

  # TODO: luks+yubikey+secureboot https://www.reddit.com/r/NixOS/comments/xrgszw/comment/iqf1gps/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button
  zramSwap.enable = false;
  # TODO evaluate https://github.com/vrmiguel/bustd instead
  services.earlyoom = {
    enable = true;
    freeMemThreshold = 2;
    freeSwapThreshold = 2;
    enableNotifications = true;
  };
  imports = [
    ./state-version.nix
    ./hardware-configuration.nix
    ./cinnamon.nix
    ./steam-library.nix
    ./disko.nix
    ./bootloader.nix
    ./services.nix
    ./virtualisation.nix
    ./sops.nix
    ./bcachefs.nix
    ./footswitch.nix
    ./nix-serve.nix
    # ./nullfs.nix
    ./users.nix
  ];
}

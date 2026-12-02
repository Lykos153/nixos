{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    ./disks.nix
    ./bootloader.nix
    ./services.nix
    ./users.nix
    ./cinnamon.nix
    ./amd.nix
    ./state-version.nix
  ];
  booq.full.enable = true;
  booq.sops.enable = false;
  booq.gaming.enable = true;
  booq.gaming.steamFrameSupport = true;
  booq.audio.backend = "pipewire";
  booq.networking.networkmanager = true;
  environment.systemPackages = with pkgs; [
    ncdu
    ultrastardx
    proton-vpn-cli
    proton-vpn
  ];
}

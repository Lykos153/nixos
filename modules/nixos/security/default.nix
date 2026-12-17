{
  lib,
  config,
  pkgs,
  ...
}: {
  imports = [./securityKeys.nix];

  services.openssh.settings.PasswordAuthentication = false;
  services.openssh.settings.PermitRootLogin = "prohibit-password";
  services.openssh.settings.PubkeyAcceptedAlgorithms = "-ssh-ed25519";
  services.openssh.settings.RequiredRSASize = 3072;
  programs.ssh.extraConfig = ''
    Host *
      HostKeyAlgorithms -ssh-ed25519
      RequiredRSASize 3072
  '';

  security.sudo-rs.enable = true;
  security.sudo-rs.wheelNeedsPassword = config.security.sudo.wheelNeedsPassword;
}

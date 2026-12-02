{
  booq.gui.xmonad.enable = false;
  booq.gui.river.enable = false;
  booq.gui.mangowm.enable = true;
  booq.gui.safeeyes.enable = true;
  booq.vscodium.useBlack = true;
  booq.jujutsu.enable = true;

  programs.git.settings.user.email = "silvio@booq.org";
  programs.git.settings.user.name = "Silvio Ankermann";
  programs.jujutsu.settings.user.name = "Silvio Ankermann";
  programs.jujutsu.settings.user.email = "silvio@booq.org";

  imports = [
    ./mail.nix
    ./sops.nix
    ./nushell.nix
  ];
}

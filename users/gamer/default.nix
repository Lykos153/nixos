{pkgs, ...}: {
  programs.gnome-shell = {
    enable = true;
  };
  dconf = {
    enable = true;
    settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
  };
  home.packages = with pkgs; [
    discord

    # elite dangerous
    min-ed-launcher
    # ed-odyssey-materials-helper # has been dropped
    # edhm-ui
    edmarketconnector

  ];
  booq.lib.allowUnfreePackages = ["discord" "discord-unwrapped"];
}

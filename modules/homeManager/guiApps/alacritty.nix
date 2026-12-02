{
  config,
  lib,
  ...
}: {
  config = lib.mkIf config.booq.gui.enable {
    programs.alacritty = {
      enable = true;
      settings = {
        scrolling.history = 100000;
        keyboard.bindings = [
          {
            mods = "Control|Shift";
            key = "Return";
            action = "SpawnNewInstance";
          }
        ];
        env = {
          TERM = "xterm-256color";
        };
      };
    };
  };
}

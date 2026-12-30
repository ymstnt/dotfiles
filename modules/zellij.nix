{ pkgs, ... }:

{
  hm.programs = {
    zellij = {
      enable = true;
      package = pkgs.unstable.zellij;
      enableZshIntegration = true;
      attachExistingSession = true;
      settings = {
        show_startup_tips = false;
        session_name = "main";
        attach_to_session = true; # Fixed by overlay: https://github.com/zellij-org/zellij/issues/5643
        mouse_hover_tips = false;
        nested_session_handling = "descend";
        session_serialization = true;
        keybinds = {
          shared_except = {
            _args = [ "locked" ];
            _children = [
              {
                bind = {
                  _args = [ "Alt g" ];
                  _children = [
                    {
                      LaunchPlugin = {
                        _args = [ "filepicker" ];
                      };
                    }
                  ];
                };
              }
            ];
          };
          pane._children = [
            {
              bind = {
                _args = [ "q" ];
                _children = [
                  {
                    CloseFocus = { };
                  }
                  {
                    SwitchToMode = {
                      _args = [ "Normal" ];
                    };
                  }
                ];
              };
            }
            {
              unbind = {
                _args = [ "x" ];
              };
            }
          ];
          tab._children = [
            {
              bind = {
                _args = [ "q" ];
                _children = [
                  {
                    CloseTab = { };
                  }
                  {
                    SwitchToMode = {
                      _args = [ "Normal" ];
                    };
                  }
                ];
              };
            }
            {
              unbind = {
                _args = [ "x" ];
              };
            }
          ];
        };
        terminal = {
          font = "JetBrainsMonoNL Nerd Font";
          font_tsize = 12;
          cursor_style = "block";
          theme = {
            background = "#1C1C1F";
            foreground = "#FFFFFF";
            cursor = "#FFFFFF";
            black = "#241F31";
            red = "#C01C28";
            green = "#2EC27E";
            yellow = "#F5C211";
            blue = "#1E78E4";
            magenta = "#9841BB";
            cyan = "#0AB9DC";
            white = "#C0BFBC";
            bright_black = "#C0BFBC";
            bright_red = "#ED333B";
            bright_green = "#ED333B";
            bright_yellow = "#F8E45C";
            bright_blue = "#51A1FF";
            bright_magenta = "#C061CB";
            bright_cyan = "#4FD2FD";
            bright_white = "#F6F5F4";
          };
        };
      };
    };
  };
}

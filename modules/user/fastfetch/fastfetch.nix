{ pkgs, ... }: {
  programs.fastfetch = {
    enable = true;
    package = pkgs.fastfetch;
    settings = {
      logo = {
        type = "kitty";
        source = "/home/nokkudimu/.dotfiles/modules/user/fastfetch/logo_black.png";
        width = 50;
        padding = {
            top = 3;
            left = 4;
        };
    };
    modules = [
        "break"
        {
            type = "title";
            format = "Welcome, {user-name-colored}. Host {host-name-colored} is ready.";
             color = {
              user = "black";
              host = "black";
           };
        }
        {
            type = "custom";
            outputColor = "light_white";
            format = "------------------------------------------------------------";
        }
        #"break",
        {
            type = "custom";
            outputColor = "light_red";
            format = "──────────────────────────Hardware──────────────────────────";
        }
        {
            type = "host";
            key = "┌ ┌HOST";
            keyColor = "red";
        }
        {
            type = "board";
            key = "│ ├─MBD";
            keyColor = "red";
        }
        {
            type = "cpu";
            key = "│ ├─CPU";
            keyColor = "red";
        }
        {
            type = "gpu";
            key = "│ ├─GPU";
            keyColor = "red";
        }
        {
            type = "disk";
            key = "│ ├─DSK";
            keyColor = "red";
        }
        {
            type = "display";
            key = "│ ├SCRN";
            keyColor = "red";
        }
        {
            type = "memory";
            key = "└ └─MEM";
            keyColor = "red";
        }
        {
            type = "custom";
            outputColor = "light_red";
            format = "────────────────────────────────────────────────────────────";
        }
        #"break",
        {
            type = "custom";
            outputColor = "light_yellow";
            format = "──────────────────────────Software──────────────────────────";
        }
        {
            type = "os";
            key = "┌ ┌──OS";
            keyColor = "yellow";
        }
        {
            type = "kernel";
            key = "│ ├KRNL";
            keyColor = "yellow";
        }
        {
            type = "bios";
            key = "│ ├BIOS";
            keyColor = "yellow";
        }
        {
            type = "initsystem";
            key = "│ ├INIT";
            keyColor = "yellow";
        }
        {
            type = "packages";
            key = "│ ├PKGS";
            keyColor = "yellow";
        }
        {
            type = "shell";
            key = "└ └──SH";
            keyColor = "yellow";
        }
        "break"
        {
            type = "de";
            key = "┌ ┌──DE";
            keyColor = "magenta";
        }
        {
            type = "lm";
            key = "│ ├──LM";
            keyColor = "magenta";
        }
        {
            type = "wm";
            key = "│ ├──WM";
            keyColor = "magenta";
        }
        {
            type = "wmtheme";
            key = "│ ├─WMT";
            keyColor = "magenta";
        }
        {
            type = "terminal";
            key = "│ ├TERM";
            keyColor = "magenta";
        }
        {
            type = "theme";
            key = "└ └─THM";
            keyColor = "magenta";
        }
        {
            type = "custom";
            outputColor = "light_magenta";
            format = "────────────────────────────────────────────────────────────";
        }
        #"break",
#        {
#            "type": "colors"
#        },

        {
            type = "colors";
            paddingRight = 2;
            symbol = "square";
        }
 
    ];
    };
  };
}
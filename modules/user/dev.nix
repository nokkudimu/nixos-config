{ config, pkgs, ... }:

{
  
    programs.git = {
    enable = true;
    settings = {
      user = {
        name = "nokkudimu";
        email = "nokkudimu@example.com"; 
    }; 
     init.defaultBranch = "main";
   };
  };

    programs.vscode = {
    enable = true;
    package = pkgs.vscode; 
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        jnoortheen.nix-ide
      ];
      userSettings = {
        "editor.fontSize" = 14;
        "git.enableSmartCommit" = true;
        "git.confirmSync" = false;
        "explorer.confirmDragAndDrop" = false;
      };
    };
  };
}
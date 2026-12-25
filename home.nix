{ config, lib, pkgs, ... }:

{
  home.username = "nokkudimu";
  home.homeDirectory = "/home/nokkudimu";

  nixpkgs.config ={
    allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "vscode"
    ];
  };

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
    };
  };
};

  home.stateVersion = "26.11"; # Please read the comment before changing.

  home.packages = [

  ];

  home.file = {
   
  };

  home.sessionVariables = {
    
  };  
 
  programs.bash = {
    enable = true;
    shellAliases = {
     ".." = "cd ..";
     ll = "ls -l";
    }; 
  }; 
 
  programs.home-manager.enable = true;
}

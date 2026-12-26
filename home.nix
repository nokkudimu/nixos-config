{ config, lib, pkgs, ... }:

{

  imports = [
    ./modules/user/dev/default.nix
    ./modules/user/social/default.nix
  ];

  home.username = "nokkudimu";
  home.homeDirectory = "/home/nokkudimu";

  #nixpkgs.config ={
  #  allowUnfreePredicate =
  #  pkg:
  #  builtins.elem (lib.getName pkg) [
  #    "vscode"
  #  ];
  #};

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

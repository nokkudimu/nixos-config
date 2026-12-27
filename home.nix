{ config, lib, pkgs, ... }:

{

  imports = [
    ./modules/user/dev.nix
    ./modules/user/social.nix
    ./modules/user/gaming.nix
    ./modules/user/fastfetch/fastfetch.nix
  ];

  home.username = "nokkudimu";
  home.homeDirectory = "/home/nokkudimu";

  home.stateVersion = "26.11"; # Please read the comment before changing.

  home.packages = with pkgs; [
    spotify
    telegram-desktop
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

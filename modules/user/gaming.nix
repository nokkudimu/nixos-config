{ pkgs, ... }: {
  programs.lutris = {
    enable = true;
    extraPackages = with pkgs; [
      winetricks
    ];
    protonPackages = with pkgs; [
      proton-ge-bin
    ];
    winePackages = with pkgs; [
      wineWow64Packages.full
    ];
  };
}
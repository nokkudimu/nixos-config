{ config, pkgs, ... }:

{
  programs.dconf.enable = true;

  environment.systemPackages = with pkgs; [
    gnome-boxes
    qemu
  ];

  virtualisation.libvirtd.enable = true;
  boot.kernelModules = [ "kvm-amd" ]; # or "kvm-amd"
}
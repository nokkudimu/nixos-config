{ config, pkgs, ... }:

{

  networking.nftables.enable = true;

  systemd.services.zapret = {
    enable = true;
    after = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];
    description = "Custom Script Service";
    path = with pkgs; [ sudo git nftables iproute2 coreutils curl ];
    serviceConfig = {
        Type = "simple";
        WorkingDirectory="/home/nokkudimu/.dotfiles/modules/system/zapret/files";
        User="root";
        ExecStart=''
          ${pkgs.bash}/bin/bash /home/nokkudimu/.dotfiles/modules/system/zapret/files/service.sh run --config conf.env
        '';
        KillMode = "control-group";
        TimeoutStopSec = "10s";
        ExecStopPost=''
          ${pkgs.coreutils}/bin/echo  "Сервис завершён"
        '';
        PIDFile=''
          /run/zapret_discord_youtube.pid
        '';
        Restart = "on-failure";
        RestartSec = "5s";
    };
  };

}
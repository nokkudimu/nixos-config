# useful links
# https://github.com/kartavkun/zapret-discord-youtube
# https://github.com/playreaver/zapret-nixos/blob/master/RU.md
{ ... }:
{
  services.zapret-discord-youtube = {
    enable = true;
    configName = "general (ALT11)"; 

    gameFilter = "all"; # или "all", "tcp", "udp"

    youtubeWs = "ws-disorder";

    ipv6 = false;

    listGeneral = [
      "example.com"
      "test.org"
      "mysite.net"
    ];

    listExclude = [
      "ubisoft.com"
      "origin.com"
    ];

    ipsetAll = [
      "192.168.1.0/24"
      "10.0.0.1"
    ];

    ipsetExclude = [ "203.0.113.0/24" ];

  };
}

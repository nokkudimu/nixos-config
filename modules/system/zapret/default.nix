# https://github.com/playreaver/zapret-nixos/blob/master/RU.md
{ ... }:
{
  services.zapretNixos = {
    enable = true;

    # Какие пресеты включить в hostlist.
    presets = {
      discord = true;
      spotify = true;
      cloudflare = true;
      youtube = true;
      telegram = true;
    };

    # Дополнительные суффиксы hostname (необязательно).
    extraHosts = [ "example.com" ];

    queueNum = 200;

    desync = "multidisorder";
    splitPos = "1,sniext+1,host+1,midsld-2,midsld,midsld+2,endhost-1";
  };
}
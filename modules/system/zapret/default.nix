# useful links
# https://github.com/kartavkun/zapret-discord-youtube
# https://github.com/playreaver/zapret-nixos/blob/master/RU.md
{ ... }:
{
  services.zapret-discord-youtube = {
    enable = true;
    configName = "general (ALT11)"; # Или любой конфиг из папки strategies (general, general (ALT), general (SIMPLE FAKE) и т.д.)

    # Game Filter: "null" (отключен), "all" (TCP+UDP), "tcp" (только TCP), "udp" (только UDP)
    gameFilter = "all"; # или "all", "tcp", "udp"

    # YouTube WS: null (по умолчанию ws-disorder), "ws-disorder", "ws-disorder2", "ws-fake", "disabled"
    youtubeWs = null;

    # IPv6 в zapret: true, если у провайдера есть IPv6 и без него обход не работает
    ipv6 = false;

    # Подмена активных фейков (аналог пункта "Заменить активные фейки" в utils-zapret).
    # Режим 1: ИМЯ .bin из репозитория Flowseal, файлы качаются сами
    # activeDiscordFake = "tls_clienthello_4pda_to.bin";
    # activeGameFake = "quic_initial_tencent_com.bin";
    # Режим 2: СВОЙ фейк по пути в вашей репе конфигов (например через home-manager)
    # activeDiscordFake = ../my-fakes/discord.bin;
    # activeGameFake = ../my-fakes/game.bin;
    # Подмена применяется при nixos-rebuild switch

    # Добавляем кастомные домены в list-general-user.txt
    listGeneral = [
      "example.com"
      "test.org"
      "mysite.net"
    ];

    # Добавляем домены в list-exclude-user.txt (исключения)
    listExclude = [
      "ubisoft.com"
      "origin.com"
    ];

    # Добавляем IP адреса в ipset-all.txt
    ipsetAll = [
      "192.168.1.0/24"
      "10.0.0.1"
    ];

    # Добавляем IP адреса в ipset-exclude-user.txt (исключения)
    ipsetExclude = [ "203.0.113.0/24" ];

    # Необязательно: пользовательские hostlists и конфиги.
    # extraHostlists может содержать несколько файлов.
    # Если нужен пример для GitHub, раскомментируйте блок ниже
    # и оставьте в configName выбранный вами готовый конфиг.
    #
    # extraHostlists."list-github.txt" = [
    #   "github.com"
    #   "api.github.com"
    #   "raw.githubusercontent.com"
    #   "objects.githubusercontent.com"
    #   "githubusercontent.com"
    #   "githubassets.com"
    # ];
    #
    # extraHostlists."list-custom.txt" = [
    #   "example.com"
    #   "example.org"
    # ];
    #
    # nfqwsAppend = [
    #   ''--filter-tcp=443 --hostlist="$ZAPRET_BASE/hostlists/list-github.txt" --payload=tls_client_hello --lua-desync=fake:blob=fake_default_tls:tcp_md5''
    # ];
    #
    # Для полностью ручного конфига можно создать отдельный файл:
    # extraConfigs."my-custom-config" = ''
    #   NFQWS2_ENABLE=1
    #   NFQWS2_OPT="
    #   --filter-tcp=443 --hostlist="$ZAPRET_BASE/hostlists/list-github.txt" --payload=tls_client_hello --lua-desync=fake:blob=fake_default_tls:tcp_md5
    #   "
    # '';
  };
}

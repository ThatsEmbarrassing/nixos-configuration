_:
let
  nameservers = [
    "1.1.1.1"
    "8.8.8.8"
  ];
in
{
  environment.etc."nfqws/4pda.bin".source = ./files/4pda.bin;

  networking = {
    inherit nameservers;

    networkmanager.dns = "systemd-resolved";
  };

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSOverTLS = "true";
      Domains = [ "~." ];
    };
  };

  services.zapret = {
    enable = true;
    udpSupport = true;
    udpPorts = [
      "50000:50099"
      "19294:19344"
    ];

    params = [
      "--filter-tcp=443"
      "--hostlist-domains=youtube.com,music.youtube.com,googlevideo.com,ytimg.com,youtu.be,ggpht.com,googleapis.com,googleusercontent.com,gstatic.com"
      "--dpi-desync=fake,multidisorder"
      "--dpi-desync-ttl=1"
      "--dpi-desync-autottl=-2"
      "--dpi-desync-split-pos=midsld"

      "--new"
      "--filter-tcp=443,2053,2083,2087,2096,8443"
      "--hostlist-domains=discord.com,discordapp.com,discordapp.net,discord.gg,discord.media,discord.co,discord.dev,discord.gift,discord.new,discordstatus.com,discordcdn.com,discordsays.com"
      "--dpi-desync=fake,multisplit"
      "--dpi-desync-split-seqovl=681"
      "--dpi-desync-split-pos=1"
      "--dpi-desync-fooling=ts"
      "--dpi-desync-repeats=3"
      "--dpi-desync-split-seqovl-pattern=/etc/nfqws/4pda.bin"
      "--dpi-desync-fake-tls=/etc/nfqws/4pda.bin"

      "--new"
      "--filter-udp=19294-19344,50000-65535"
      "--dpi-desync=fake"
      "--dpi-desync-repeats=6"
      "--dpi-desync-any-protocol"
    ];
  };
}

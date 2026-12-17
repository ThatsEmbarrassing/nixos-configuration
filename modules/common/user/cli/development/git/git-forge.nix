{ host, keyname }:
{ config, lib, ... }:
let
  cfg = config.profiles.development.cli;
in
{
  programs.git.settings.url = lib.mkIf cfg.enable {
    "git@${host}:".insteadOf = "https://${host}/";
  };

  programs.ssh.settings = lib.mkIf cfg.enable {
    ${host} = {
      HostName = host;
      User = "git";
      IdentityFile = "~/.ssh/id_ed25519-${keyname}";
      IdentitiesOnly = "yes";
    };
  };
}

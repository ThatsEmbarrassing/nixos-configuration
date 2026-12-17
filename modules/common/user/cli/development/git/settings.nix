{ config, lib, ... }:
let
  cfg = config.profiles.development.cli;
in
{
  programs.git.settings = lib.mkIf cfg.enable {
    user = {
      name = "Ember";
      email = "Ember@noreply.local";
    };

    core.editor = config.home.sessionVariables.EDITOR;

    init.defaultBranch = "main";
    pull.rebase = true;
    fetch.prune = true;
    push.autoSetupRemote = true;

    alias = {
      co = "checkout";
      st = "status";
      cm = "commit -m";
      ca = "commit --amend";
      lg = "log --oneline --graph --decorate";
    };
  };
}

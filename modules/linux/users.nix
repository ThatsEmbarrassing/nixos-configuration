{
  root,
  config,
  pkgs,
  ...
}:
{
  sops.secrets."ember/password" = {
    sopsFile = "${root}/secrets/users/ember.yaml";
    neededForUsers = true;
  };

  users.mutableUsers = false;

  users.users.ember = {
    isNormalUser = true;
    description = "Ember";
    hashedPasswordFile = config.sops.secrets."ember/password".path;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    shell = pkgs.zsh;
  };
}

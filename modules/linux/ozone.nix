{ config, lib, ... }: {
  config = lib.mkIf config.profiles.gui.enable {
    environment.sessionVariables.NIXOS_OZONE_WL = "1";
  };
}

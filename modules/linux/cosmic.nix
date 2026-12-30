{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.profiles.gui.session = lib.mkOption {
    type = lib.types.nullOr (lib.types.enum [ "cosmic" ]);
  };

  config = lib.mkIf (config.profiles.gui.session == "cosmic") {
    services.displayManager.cosmic-greeter.enable = true;
    services.desktopManager.cosmic.enable = true;

    environment = {
      systemPackages = [
        pkgs.cosmic-osk
      ];

      sessionVariables = {
        COSMIC_DISABLE_DIRECT_SCANOUT = "1";
        COSMIC_DISABLE_OVERLAY_SCANOUT = "1";
      };
    };
  };
}

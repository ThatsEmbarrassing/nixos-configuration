{ config, ... }: {
  services.flatpak.enable = config.profiles.gui.enable;
}

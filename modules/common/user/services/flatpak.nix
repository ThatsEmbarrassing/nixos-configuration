{ hostProfiles, lib, ... }: {
  services.flatpak = lib.mkIf hostProfiles.profiles.gui.enable {
    enable = true;
    update = {
      onActivation = false;
      auto = {
        enable = true;
        onCalendar = "weekly";
      };
    };
  };
}

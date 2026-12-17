{ lib, ... }: {
  options.profiles.development.gui.enable = lib.mkEnableOption "development gui apps" // {
    default = true;
  };

  imports = [
    ./zed
  ];

}

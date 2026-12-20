{ config, ... }:
let
  home = config.home.homeDirectory;
in
{

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    setSessionVariables = true;

    # TODO Translate directory names into English
    desktop = "${home}/Рабочий стол";
    documents = "${home}/Документы";
    download = "${home}/Загрузки";
    pictures = "${home}/Изображения";
    videos = "${home}/Видео";

    projects = "${home}/Projects";
  };
}

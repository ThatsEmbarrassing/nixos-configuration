{ unstable }:
_final: _prev: {
  cosmic-applibrary = unstable.cosmic-app-library;

  inherit (unstable)
    cosmic-applets
    cosmic-bg
    cosmic-comp
    cosmic-files
    cosmic-greeter
    cosmic-idle
    cosmic-initial-setup
    cosmic-launcher
    cosmic-notifications
    cosmic-osd
    cosmic-osk
    cosmic-panel
    cosmic-session
    cosmic-settings
    cosmic-settings-daemon
    cosmic-workspaces-epoch
    xdg-desktop-portal-cosmic
    ;
}

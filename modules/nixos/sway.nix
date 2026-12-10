{ config, pkgs, ... }:

{
  services.displayManager.gdm.enable = true;
  services.accounts-daemon.enable = true;

  # for SVG icon support in swaybar
  programs.gdk-pixbuf.modulePackages = [ pkgs.librsvg ];

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  security.polkit.enable = true;

  # the swaybar bluetooth block opens blueman-manager on click
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  services.gnome.gnome-keyring.enable = true;
  security.pam.services = {
    waylock.enableGnomeKeyring = true;
    gdm.enableGnomeKeyring = true;
  };

  environment.systemPackages = with pkgs; [
    rofi
  ];

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    # The X11 bell module segfaults PipeWire 1.6.6 whenever Xwayland exits
    # (sway runs it lazily with -terminate), which leaves Chromium with no
    # audio devices. The bell is only for legacy X apps, so turn it off.
    extraConfig.pipewire."99-disable-x11-bell" = {
      "context.properties" = {
        "module.x11.bell" = false;
      };
    };
  };

  xdg.portal = {
    enable = true;
    wlr.enable = true;

    wlr.settings = {
      screencast = {
        max_fps = 60;
        chooser_type = "dmenu";
        chooser_cmd = "${pkgs.rofi}/bin/rofi -dmenu";
      };
    };

    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];

    config.sway = {
      default = [ "gtk" ];
      "org.freedesktop.impl.portal.ScreenCast" = "wlr";
      "org.freedesktop.impl.portal.Screenshot" = "wlr";
    };
  };
}

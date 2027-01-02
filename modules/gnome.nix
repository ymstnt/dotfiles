{ pkgs, ... }:

{
  services = {
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;    
  };

  # GNOME extension support
  services.gnome.gnome-browser-connector.enable = true;

  # GNOME debloat
  environment.gnome.excludePackages = (with pkgs; [
    baobab
    decibels
    epiphany
    evince
    geary
    gnome-clocks
    gnome-connections
    gnome-extensions-app
    gnome-logs
    gnome-maps
    gnome-music
    gnome-software
    gnome-tour
    showtime
    snapshot
    totem
    yelp
  ]);

  # Disable session restart upon rebuild
  systemd.user.services.gnome-session-monitor.restartIfChanged = false;

  hm = {
    dconf.settings = {
      "org/gnome/shell" = {
        disable-user-extensions = false;

        enabled-extensions = [
          "app-hider@lynith.dev"
          "caffeine@patapon.info"
          "just-perfection-desktop@just-perfection"
          "quick-touchpad-toggle@kramo.hu"
          "status-icons@gnome-shell-extensions.gcampax.github.com"
          "system-monitor@gnome-shell-extensions.gcampax.github.com"
        ];

        favorite-apps = [
          "brave-origin.desktop"
          "thunderbird.desktop"
          "discord.desktop"
          "com.discord.libdiscord.desktop"
          "beepertexts.desktop"
          "dev.zellij.Zellij.desktop"
          "org.gnome.Console.desktop"
          "HiFile.desktop"
          "org.gnome.Nautilus.desktop"
          "lunatask.desktop"
          "anki.desktop"
          "spotify.desktop"
        ];
      };
      "org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
        gtk-theme = "adw-gtk3-dark";
        icon-theme = "MoreWaita";
      };
      "org/gnome/desktop/wm/preferences" = {
        button-layout = "appmenu:close";
      };
      "org/gnome/shell/keybindings" = {
        show-screenshot-ui = [
          "Print"
          "<Super><Shift>S"
        ];
      };
      "org/gnome/Console" = {
        audible-bell = false;
        custom-font = "JetBrainsMonoNL Nerd Font 12";
        font-scale = 1;
        ignore-scrollback-limit = true;
        use-system-font = false;
      };
    };

    gtk = {
      enable = true;
      gtk3 = {
        bookmarks = [
          "file:///home/ymstnt/Documents"
          "file:///home/ymstnt/Downloads"
          "file:///home/ymstnt/Pictures"
          "file:///home/ymstnt/Videos"
          "file:///home/ymstnt/Music"
          "file:///home/ymstnt/Documents/PROJEKTEK"
          "file:///home/ymstnt/Documents/Egyetem"
          "file:///home/ymstnt/dotfiles dotfiles"
          "file:///etc/nixos nixos"
          "file:///home/ymstnt/.local/share .local"
          "file:///home/ymstnt/.config .config"
          "sftp://ymstnt@raspi5.tchfoo.com:42728/home/ymstnt/Files Shared Drive"
          "sftp://ymstnt@raspi5.tchfoo.com:42728/hdd/ Storage"
        ];

        extraConfig = {
          gtk-application-prefer-dark-theme = 1;
        };
      };
      gtk4 = {
        theme = null;
        extraConfig = {
          gtk-application-prefer-dark-theme = 1;
        };
      };
    };

    qt = {
      enable = false;
      platformTheme.name = "gtk"; # Breaks PacketTracer theme :(
      style.name = "adwaita-dark";
    };

    home.packages = (with pkgs; [
      adwaita-qt
      adw-gtk3
      dconf-editor
      gnome-extension-manager
      gnome-tweaks
      morewaita-icon-theme
      papers
      refine
    ]) ++ (with pkgs.gnomeExtensions; [
      app-hider
      caffeine
      just-perfection
      quick-touchpad-toggle
      status-icons
      system-monitor
    ]);
  };
}

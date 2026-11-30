{ pkgs, ... }:

{
  programs.gnupg.agent.enable = true;

  hm.home.packages = (with pkgs; [
    cryptomator
    gimp3
    gparted
    inkscape-with-extensions
    lifeograph
    master.hifile
    mpv
    obs-studio
    onlyoffice-desktopeditors
    qalculate-gtk
    nur.repos.gepbird.sunbird
    teamspeak6-client
    telegram-desktop
    tenacity
    vlc
    xclicker
    xournalpp
    zotero
  ]) ++ (with pkgs; [
    # Electron apps
    nur.repos.ymstnt.beeper
    nur.repos.ymstnt.deepdwn
    nur.repos.ymstnt.eidos-lite
    discord
    drawio
    filen-desktop
    grayjay
    itch
    nur.repos.ymstnt.lunatask
    obsidian
    spotify
    teams-for-linux
  ]) ++ (with pkgs; [
    # GTK apps
    celluloid
    collision
    czkawka
    eyedropper
    packet
    pika-backup
    rnote
    stable.mission-center
    typesetter
  ]) ++ (with pkgs.kdePackages; [
    kdenlive
  ]);

  nixpkgs.config.permittedInsecurePackages = [
    "temurin-bin-19.0.2"
    "firefox-esr-140-bin-unwrapped-140.17.0esr"
  ];
}

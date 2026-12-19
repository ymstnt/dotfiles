{ self, pkgs, ... }:

{
  imports =
    [ ./hardware-configuration.nix ] ++
      self.nixosModules.allImportsExcept [
        "borgbackup"
        "flatpak"
        "games"
        "gpu-screen-recorder"
        "nix-serve"
        "packettracer"
        "steam"
        "touchpad"
        "via"
        "virtualbox"
        "vmware"
      ];

  boot = {
    loader = {
      timeout = 3;
      efi.canTouchEfiVariables = true;
      limine = {
        enable = true;
        extraEntries = ''
          /Windows 11
            protocol: efi
            path: boot():/EFI/Microsoft/Boot/bootmgfw.efi
        '';
        maxGenerations = 10;
        style = {
          wallpapers = [
            ./limine_cassiopeia.jpg
          ];
          interface = {
            helpHidden = true;
          };
        };
        secureBoot.enable = true;
      };
      grub.enable = false;
      systemd-boot.enable = false;
    };

    initrd = {
      # Setup keyfile
      secrets = {
        "/crypto_keyfile.bin" = null;
      };

      luks = {
        devices."luks-4a3b28c6-8757-41ee-a2bc-14364ba667ef".device = "/dev/disk/by-uuid/4a3b28c6-8757-41ee-a2bc-14364ba667ef";
        devices."luks-4a3b28c6-8757-41ee-a2bc-14364ba667ef".keyFile = "/crypto_keyfile.bin";
      };
    };
  };

  environment.systemPackages = [ pkgs.sbctl ];

  networking.hostName = "cassiopeia";

  services.timesyncd.enable = true;

  # GPU

  # Tell Xorg to use the modesetting driver
  services.xserver.videoDrivers = [ "modesetting" ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "23.05"; # Did you read the comment?
}

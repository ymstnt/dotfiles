{ self, pkgs, ... }:

{
  imports =
    [ ./hardware-configuration.nix ] ++
      self.nixosModules.allImportsExcept [
        "borgbackup"
        "flatpak"
        "games"
        "gpu-screen-recorder"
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
          wallpapers = [ ];
          interface = {
            helpHidden = true;
            branding = "lacerta | ThinkPad X13 G6";
          };
        };
        secureBoot.enable = true;
      };
      grub.enable = false;
      systemd-boot.enable = false;
    };

    initrd = {
      luks = {
        devices."cryptroot" = {
          allowDiscards = true;
          bypassWorkqueues = true;
        };
      };
    };
  };

  environment.systemPackages = [ pkgs.sbctl ];

  networking.hostName = "lacerta";

  services.timesyncd.enable = true;

  services.fprintd.enable = true;
 
  services.fwupd.uefiCapsuleSettings = {
    EnableEfiDebugging = true;
  };
  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?
}

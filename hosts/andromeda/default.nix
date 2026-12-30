{ self, config, ... }:

{
  imports =
    [ ./hardware-configuration.nix ] ++
      self.nixosModules.allImportsExcept [
        "nix-serve"
        "vmware"
        "winboat"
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
            path: uuid(6db2c526-be97-4ab8-bf2f-a5867ba6cda0):/EFI/Microsoft/Boot/bootmgfw.efi
        '';
        maxGenerations = 10;
        style = {
          wallpapers = [
            ./limine_andromeda.jpg
          ];
          interface = {
            helpHidden = true;
          };
        };
      };
      grub.enable = false;
      systemd-boot.enable = false;
    };
  };

  networking.hostName = "andromeda";

  environment.sessionVariables = {
    XCURSOR_SIZE = 28;
  };

  # GPU

  # Tell Xorg to use the nvidia driver
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    # Modesetting is needed for most wayland compositors
    modesetting.enable = true;
    # Use the open source version of the kernel module
    # Only available on driver 515.43.04+
    open = false;
    # Enable the nvidia settings menu
    nvidiaSettings = true;
    # Optionally, you may need to select the appropriate driver version for your specific GPU.
    package = config.boot.kernelPackages.nvidiaPackages.beta;
    # Fix screen tearing
    forceFullCompositionPipeline = true;
    # Fix weird suspend
    powerManagement.enable = false;
    powerManagement.finegrained = false;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "23.05"; # Did you read the comment?
}

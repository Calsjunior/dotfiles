{
  user,
  hostname,
  ...
}:
{
  nix.settings = {
    auto-optimise-store = true;
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    extra-substituters = [
      "https://nix-community.cachix.org"
      "https://cache.nixos-cuda.org"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
    ];
  };

  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "25.11";

  networking.hostName = hostname;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };

  time.timeZone = "Asia/Phnom_Penh";

  users.users.${user} = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  sys = {
    hardware.intel.enable = true;
    dm.ly.enable = true;
    core.enable = true;
    shell.zsh.enable = true;
    secrets.enable = true;
    fonts = {
      enable = true;
      defaultMonospace = "Lilex Nerd Font";
    };
    portals.xdg-desktop-portal = {
      enable = true;
      termfilechooser.enable = true;
    };
    sudo.enable = true;
  };

  wm.umbriel.enable = true;

  desktop = {
    gpu-screen-recorder.enable = true;
    keyring = {
      enable = true;
      unlockOnLogin = [ "ly" ];
    };
  };
}

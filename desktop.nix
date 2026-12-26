{ config, pkgs, ... }:

{
  
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-rime
      ];
    };
  };

  services = {
    desktopManager.plasma6.enable = true;
    displayManager.plasma-login-manager.enable = true;
  };

  environment.systemPackages = with pkgs; [
    clash-verge-rev vscodium firefox
    vlc wineWow64Packages.stable
  ];

  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark;
    dumpcap.enable = true;
    usbmon.enable = false;
  };
  users.users.nono.extraGroups = [ "wireshark" ];

  programs.gamemode.enable = true;
  programs.steam = {
    enable = true;
    extraPackages = with pkgs; [
      kdePackages.breeze
    ];
  };
}


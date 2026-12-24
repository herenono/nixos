{ config, pkgs, ... }:

{
  
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services = {
    desktopManager.plasma6.enable = true;
    displayManager.plasma-login-manager.enable = true;
  };

  environment.systemPackages = with pkgs; [
    clash-verge-rev vscodium firefox
    vlc wineWow64Packages.stable
  ];

  programs.gamemode.enable = true;
  programs.steam = {
    enable = true;
    extraPackages = with pkgs; [
      kdePackages.breeze
    ];
  };
}

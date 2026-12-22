{ config, pkgs, ... }:

{

  services = {
    desktopManager.plasma6.enable = true;
    displayManager.plasma-login-manager.enable = true;
  };

  environment.systemPackages = with pkgs; [
    clash-verge-rev vscodium firefox
    kdePackages.dragon
  ];

  programs.gamemode.enable = true;
  programs.steam = {
    enable = true;
  };
}

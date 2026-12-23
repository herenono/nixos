{ config, pkgs, ... }:

{

  networking.wireless.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  security.sudo = {
    enable = true;
    wheelNeedsPassword = false;
  };

  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    # tools
    ntfs3g
    vim nano
    which unzip
    cronie htop psmisc fastfetch
    curl wget nload subfinder nmap
    git gnumake
    openssl mkcert easyrsa
    # dev
    python314 python314Packages.pip
    go
    nodejs
    rustc cargo
    # ops
    docker docker-compose
    ansible terraform awscli2
    # ai
    codex
  ];

  virtualisation.docker.enable = true;

  programs.git = {
    enable = true;
    config.user.name = "nono";
    config.user.email = "nonodevops@gmail.com";
    config.init.defaultBranch = "main";
  };

}
{ config, pkgs, ... }:

{

  environment.systemPackages = with pkgs; [
    # tools
    vim nano
    which unzip
    cronie htop psmisc fastfetch
    curl wget nload subfinder nmap
    git code-server gnumake
    openssl mkcert easyrsa
    # dev
    python314 python314Packages.pip
    go
    nodejs
    rustc cargo
    # ops
    docker docker-compose
    ansible terraform jenkins awscli2
    prometheus grafana
    # ai
    codex
  ];

}
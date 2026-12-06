{ config, pkgs, ... }:

{
  boot.kernel.sysctl = {
  "net.ipv4.ip_unprivileged_port_start" = 1000;
  };

  security.sudo = {
    enable = true;
    wheelNeedsPassword = false;
  };

  networking.firewall.enable = false;
  networking.proxy.default = "http://10.0.0.10:7897";

  nixpkgs.config.allowUnfree = true;
  nix.settings = {
    trusted-users = [ "root" "nono" ];
    substituters = [
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
      "https://cache.nixos.org"
    ];
  };

  environment.systemPackages = with pkgs; [
    # tools
    vim nano
    which unzip openssh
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
    docker
    ansible terraform jenkins
    prometheus grafana
    # ai
    codex
  ];

  services.openssh.enable = true;
  users.users.nono.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIuIG09yCBD3M/WYZ9S2sJVhgauaL7KJf5j/hQlkC08r nono@nono"
    ];

  services.code-server = {
    enable = true;
    host = "10.0.0.100";
    port = 1000;
    user = "nono";
  };

  services.jenkins = {
    enable = true;
    port = 8080;
  };

  services.prometheus = {
    enable = true;
    extraFlags = [
      "--config.file=/home/nono/data/prometheus/prometheus.yml"
    ];
  };

  services.grafana = {
    enable = true;
    settings.server.http_addr = "10.0.0.100";
    settings.server.http_port = 3000;
    settings.security.secret_key = "SW2YcwTIb9zpOOhoPsMm";
  };

  virtualisation.docker.enable = true;

  programs.git = {
    enable = true;
    config.user.name = "nono";
    config.user.email = "nonodevops@gmail.com";
    config.init.defaultBranch = "main";
  };

}
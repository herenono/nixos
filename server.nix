{ config, pkgs, ... }:

{

  networking.firewall.enable = false;
  # networking.proxy.default = "http://10.0.0.10:7897";

  security.sudo = {
    enable = true;
    wheelNeedsPassword = false;
  };

  boot.kernel.sysctl = {
    "net.ipv4.ip_unprivileged_port_start" = 1000;
  };

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings = {
    trusted-users = [ "root" "nono" ];
    substituters = [
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
      "https://ftp.sjtu.edu.cn/nix-channels/store"
      "https://cache.nixos.org"
    ];
  };

  environment.systemPackages = with pkgs; [
    # tools
    openssh ntfs3g
    vim nano
    which unzip
    cronie htop psmisc fastfetch
    curl wget nload subfinder nmap wireshark-cli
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
    jenkins prometheus grafana
    # ai
    codex deepseek-harness 
    claude-code
  ];

  virtualisation.docker.enable = true;

  services.openssh.enable = true;
  users.users.nono.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIuIG09yCBD3M/WYZ9S2sJVhgauaL7KJf5j/hQlkC08r nono@nono"
    ];

  programs.git = {
    enable = true;
    config.user.name = "nono";
    config.user.email = "nonodevops@gmail.com";
    config.init.defaultBranch = "main";
  };

}
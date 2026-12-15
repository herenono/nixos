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
    openssh
  ];

  services.openssh.enable = true;
  users.users.nono.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIuIG09yCBD3M/WYZ9S2sJVhgauaL7KJf5j/hQlkC08r nono@nono"
    ];

}
{ config, pkgs, ... }:

{

  networking.firewall.enable = false;

  nix.settings = {
    trusted-users = [ "root" "nono" ];
    substituters = [
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
      "https://ftp.sjtu.edu.cn/nix-channels/store"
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
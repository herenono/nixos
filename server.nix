{ config, pkgs, ... }:

{
  networking.proxy.default = "http://10.0.0.10:7897";

  boot.kernel.sysctl = {
    "net.ipv4.ip_unprivileged_port_start" = 1000;
  };

  environment.systemPackages = with pkgs; [
    # code-server 
    jenkins prometheus grafana
    wineWow64Packages.stable
  ];

/*
  services.code-server = {
    enable = true;
    host = "10.0.0.100";
    port = 1000;
    user = "nono";
  };
*/

  services.jenkins = {
    enable = true;
    port = 8080;
  };

  services.prometheus = {
    enable = true;
    configText = builtins.readFile /home/nono/data/prometheus/prometheus.yml;
  };

  services.grafana = {
    enable = true;
    settings.server.http_addr = "10.0.0.100";
    settings.server.http_port = 3000;
    settings.security.secret_key = "SW2YcwTIb9zpOOhoPsMm";
  };

}
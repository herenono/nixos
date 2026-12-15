{ config, pkgs, ... }:

{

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
{ pkgs-2605, ... }:

{
  services.code-server = {
    enable = true;

    package = pkgs-2605.code-server;

    user = "nono";
    group = "users";

    host = "10.0.0.100";
    port = 1000;

    auth = "password";
  };
}
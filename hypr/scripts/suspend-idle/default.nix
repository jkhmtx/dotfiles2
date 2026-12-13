{pkgs, ...}:
pkgs.writeShellApplication {
  name = "suspend-idle";

  runtimeInputs = [
    pkgs.gawk
    pkgs.systemd
  ];

  text = builtins.readFile ./main.sh;
}

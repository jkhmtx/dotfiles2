{pkgs, ...}:
pkgs.writeShellApplication {
  name = "pomodoro-alert";

  runtimeInputs = [
    pkgs.tmux
    pkgs.uair
  ];

  text = builtins.readFile ./main.sh;
}

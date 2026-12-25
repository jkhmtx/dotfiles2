{
  pkgs,
  config,
  ...
}: let
  alert = import ./scripts/pomodoro-alert {inherit pkgs;};

  work = n: {
    id = "work-${toString n}";
    name = "Work";
    duration = "25m";
  };
  shortBreak = n: {
    id = "break-${toString n}";
    name = "Break";
    duration = "5m";
  };
in {
  config = {
    home.packages = [pkgs.uair];

    xdg.configFile."uair/uair.toml".source = (pkgs.formats.toml {}).generate "uair.toml" {
      loop_on_end = true;

      defaults = {
        autostart = false;
        command = "${alert}/bin/pomodoro-alert";
        time_format = "%M:%S";
        paused_state_text = " (paused)";
        resumed_state_text = "";
      };

      sessions = [
        (work 1)
        (shortBreak 1)
        (work 2)
        (shortBreak 2)
        (work 3)
        (shortBreak 3)
        (work 4)
        {
          id = "long-break";
          name = "Long break";
          duration = "15m";
        }
      ];
    };

    systemd.user.services.uair = {
      Unit = {
        Description = "uair pomodoro timer";
        X-Restart-Triggers = [config.xdg.configFile."uair/uair.toml".source];
      };
      Service = {
        ExecStart = "${pkgs.uair}/bin/uair --quiet";
        Environment = "TMUX_TMPDIR=%t";
        Restart = "on-failure";
      };
      Install.WantedBy = ["default.target"];
    };

    programs.tmux.extraConfig = ''
      set -g status-interval 5
      set -g status-right '#(uairctl fetch "{name} {time}{state}  " 2>/dev/null)"#{=21:pane_title}" %H:%M %d-%b-%y'
    '';
  };
}

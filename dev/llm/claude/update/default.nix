{
  pkgs,
  mySpecialArgs,
  ...
}: let
  claudeUpdate = pkgs.writeShellApplication {
    name = "claude.update";
    runtimeInputs = [pkgs.nodejs pkgs.curl pkgs.jq pkgs.gnused];

    runtimeEnv = {
      DOTFILES_DIR = mySpecialArgs.repoPath;
    };

    text = builtins.readFile ./main.sh;
  };
in {
  config = {
    home.packages = [claudeUpdate];
  };
}

{
  pkgs,
  config,
  mySpecialArgs,
  ...
}: let
  inherit (mySpecialArgs) lib;
  inherit (config.home) homeDirectory;
  nodeModules = pkgs.importNpmLock.buildNodeModules {
    npmRoot = ./.;
    packageLock = builtins.fromJSON (builtins.readFile (
      if mySpecialArgs.host == "jakeham-02"
      then ./package-lock.firewall.json
      else ./package-lock.json
    ));
    nodejs = pkgs.nodejs;
  };
  ccstatusline = import ./ccstatusline {inherit pkgs nodeModules;};
  settings = import ./settings.nix {inherit pkgs ccstatusline;};
  claude = pkgs.writeShellApplication {
    name = "claude";
    runtimeInputs = [pkgs.nodejs];
    runtimeEnv = {
      CLAUDE_CODE_DISABLE_ARTIFACT = 1;
      CLAUDE_CODE_DISABLE_ATTACHMENTS = 1;
      CLAUDE_SETTINGS = "${settings}";
      DISABLE_AUTOUPDATER = 1;
      FORCE_AUTOUPDATE_PLUGINS = 1;

      NODE_MODULES = "${nodeModules}";
    };
    text = builtins.readFile ./main.sh;
  };
in {
  imports = [./update];

  config = {
    home.packages = [claude ccstatusline];

    home.file = lib.home-manager.mkSymlinkAttrs {
      "${homeDirectory}/.config/ccstatusline/settings.json" = {
        enable = true;
        force = true;
        outOfStoreSymlink = true;
        source = ./ccstatusline/settings.json;
      };
    };
  };
}

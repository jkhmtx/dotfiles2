{
  pkgs,
  ccstatusline,
}: let
  commit = pkgs.lib.trim (builtins.readFile ./schema/COMMIT.txt);
  schema = pkgs.fetchurl {
    url = "https://raw.githubusercontent.com/SchemaStore/schemastore/${commit}/src/schemas/json/claude-code-settings.json";
    hash = pkgs.lib.trim (builtins.readFile ./schema/HASH.txt);
  };
in
  pkgs.writeTextFile {
    name = "claude-settings.json";
    text = builtins.toJSON {
      statusLine = {
        type = "command";
        command = pkgs.lib.getExe ccstatusline;
        padding = 0;
      };
      attribution = {
        commit = "";
        pr = "";
      };
      enableArtifact = false;
      feedbackSurveyRate = 0;
      gcpAuthRefresh = "gcloud auth application-default login";
      autoMemoryEnabled = false;
    };
    checkPhase = ''
      ${pkgs.check-jsonschema}/bin/check-jsonschema --schemafile ${schema} "$target"
    '';
  }

{inputs, ...}: let
  user = {
    name = "jake";

    home = "/Users/jake";
    description = null;
  };
in {
  nixpkgs = inputs.nixpkgs-work;
  system = "aarch64-darwin";
  users.${user.name} = {
    inherit user;
    repoPath = "${user.home}/dotfiles2";
    modules = [
      ../dev/direnv
      ../dev/git
      ../dev/github
      ../dev/llm/claude
      ../dev/llm/sfk
      ../dev/node
      ../dev/nvim
      ../dev/rust
      ../dev/ssh
      ../home-manager
      ../secrets/home-manager.nix
      ../shell
      ../term/emulator
      ../term/multiplexer
      inputs.sops-nix.homeManagerModules.sops
    ];
    unfree = [
      ../secrets/scripts/find-age-recipient/unfree.nix
    ];
  };
  nixOs = null;
}

{pkgs, ...}: {
  config = {
    home.packages = [
      pkgs.k9s
      pkgs.kind
      pkgs.kubectl
      pkgs.kubectx
      pkgs.kubernetes-helm
    ];
  };
}

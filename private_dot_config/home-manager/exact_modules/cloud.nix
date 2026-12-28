# Kubernetes tools. Projects pin their own versions with mise.
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    helmfile
    kubectl
    kubernetes-helm
  ];
}

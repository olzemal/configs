{ pkgs, ... }:

{
  home.packages = with pkgs; [
    docker-buildx
    fluxcd
    grafana-loki
    kind
    kubectl
    kubernetes-helm
    trivy
  ];
}

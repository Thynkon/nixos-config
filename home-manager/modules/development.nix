{ lib, pkgs, ... }:
{
  services = {
    nextcloud-client = {
      enable = true;
    };
  };
  programs = {
    k9s = {
      enable = true;
    };
    go = {
      enable = true;
    };
    lazygit = {
      enable = true;
    };

  };
  home = {
    packages = with pkgs; [
      gcc
      gitui
      gnumake
      hoppscotch
      inotify-tools
      nixd
      nodejs_26
      python313
      python313Packages.pip
      sqlite
      statix
      temurin-bin
      (pkgs.fenix.stable.withComponents [
        "cargo"
        "clippy"
        "rust-src"
        "rustc"
        "rustfmt"
        "rust-analyzer"
      ])
    ];
  };
}

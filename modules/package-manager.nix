{
  config,
  pkgs,
  inputs,
  lib,
  hostname,
  ...
}:

{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  programs.nix-ld.enable = true;

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/thynkon/programming/nixos-config/"; # sets NH_OS_FLAKE variable for you
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
}

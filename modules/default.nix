{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ./audio.nix
    ./authentication.nix
    ./bluetooth.nix
    ./boot.nix
    ./desktop-environment.nix
    ./filesystem.nix
    ./fonts.nix
    ./ia.nix
    ./input.nix
    ./locale.nix
    ./network.nix
    ./package-manager.nix
    ./printers.nix
    ./security.nix
    ./tools.nix
    ./virtualization.nix
  ];

}

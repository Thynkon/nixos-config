{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ./archives.nix
    ./browsers.nix
    ./cloud.nix
    ./communication.nix
    ./desktop-environment.nix
    ./development.nix
    ./devops.nix
    ./documents.nix
    ./email.nix
    ./hacking.nix
    ./multimedia.nix
    ./network.nix
    ./shell.nix
    ./text-editors.nix
    ./tools.nix
  ];

}

{
  inputs,
  lib,
  pkgs,
  config,
  ...
}:
{
  imports = [
    ./modules
    inputs.nix-index-database.homeModules.nix-index
  ];

  home = {
    username = "thynkon";
    homeDirectory = "/home/thynkon";

    stateVersion = "26.11";
  };


  #home.activation.chezmoi = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
  # echo -e "\033[0;34mActivating chezmoi"
  # echo -e "\033[0;34m=================="
  #  ${pkgs.chezmoi}/bin/chezmoi apply --destination ${config.home.homeDirectory}/dotfiles/
  # echo -e "\033[0;34m=================="
  #'';

  programs.nix-index.enable = true;
  programs.nix-index-database.comma.enable = true;
}

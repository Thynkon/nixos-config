
{
  inputs,
  lib,
  pkgs,
  config,
  ...
}:
{
  programs = {
    starship = {
      enable = true;
      enableFishIntegration = true;
    };

    fish = {
      enable = true;
      plugins = [
        {
          name = "grc";
          src = pkgs.fishPlugins.grc.src;
        }
        {
          name = "fzf-fish";
          src = pkgs.fishPlugins.fzf-fish.src;
        }
      ];
      # interactiveShellInit = ''
      #   source ${pkgs.nix-index}/etc/profile.d/command-not-found.fish
      # '';
    };


    lsd = {
      enable = true;
      enableFishIntegration = true;
    };

    zellij = {
      enable = true;
    };
  };

  home = {
    packages = with pkgs; [
      grc
    ];
  };
}

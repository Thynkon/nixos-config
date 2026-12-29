{ lib, pkgs, ... }:
{
  services = {
  };
  programs = {
    sioyek = {
      enable = true;
    };

  };
  home = {
    packages = with pkgs; [
      # zotero
      hayagriva
      libreoffice-stable
      pdfpc
      poppler-utils # pdftotext
      stirling-pdf
      tectonic # latex
      texlive.combined.scheme-full
      typst
      xournalpp
    ];
  };
}

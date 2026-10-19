{ config, pkgs, ... }: {
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    
    # Install dependencies natively via Nix so Mason doesn't have to download binaries
    extraPackages = with pkgs; [
      ripgrep
      fd
      fzf
      git
      gnumake
      gcc
      # Add your LSPs here later (e.g., nil, pyright, gopls)
    ];
  };
}

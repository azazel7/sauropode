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
      tree-sitter
      # LSP (language server) for lua
      lua-language-server
      stylua # format
      # LSP tool chain for rust
      rustc
      cargo
      rust-analyzer
      clippy
      rustfmt # format
      # html, css and json servers in one package
      vscode-langservers-extracted
      prettier # format
      # typescript
      typescript-language-server
      typescript
      # nix lsp and formatter
      nil
      nixfmt-rfc-style # format
      # python lsp
      ruff # linter, formatter and LSP in one binary
      basedpyright # type checker / main language server
    ];
  };
}

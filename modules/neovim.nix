{
  config,
  pkgs,
  lib,
  ...
}:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    initLua = lib.mkForce "";
    # Install dependencies natively via Nix so Mason doesn't have to download binaries
    extraPackages = with pkgs; [
      rustc
      cargo
      clippy
      rustfmt
      # Tools required for Telescope
      ripgrep
      fd
      fzf
      # Clipboard provider for 'clipboard=unnamedplus' (Wayland)
      wl-clipboard
      # Needed for lazy.nvim
      nodejs
      # Used to clone plugin and by gitsign
      git
      gnumake
      gcc
      tree-sitter
      # LSP (language server) for lua
      lua-language-server
      stylua # format
      # LSP tool chain for rust
      rust-analyzer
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

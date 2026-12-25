{
  config,
  pkgs,
  services,
  inputs,
  ...
}:

let
  dotfiles = "${config.home.homeDirectory}/sauropode/dotfiles";
  link = subpath: {
    source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${subpath}";
    recursive = true;
  };

in
{
  home.username = "magoa";
  home.homeDirectory = "/home/magoa";
  home.sessionVariables.EDITOR = "nvim";
  home.sessionVariables.VISUAL = "nvim";
  xdg.enable = true;
  imports = [
    ../../modules/neovim.nix
    ../../modules/fish.nix
    ../../modules/firefox.nix
    ../../modules/pamixer.nix
    ../../modules/sunsetr.nix
    ../../modules/niri/default.nix
    ../../modules/flowblade.nix
    ../../modules/pdftk.nix
    ../../modules/shikane.nix
    ../../modules/nvim.nix
    ./scheduled.nix
  ];
  xdg.configFile = {
    btop = link "btop";
    ncmpcpp = link "ncmpcpp";
    nvim = link "nvim";
    ranger = link "ranger";
    rmpc = link "rmpc";
    vlc = link "vlc";
    transmission = link "transmission";
    mgba = link "mgba";
  };
  home.stateVersion = "26.05";
  programs.bash = {
    enable = true;
    shellAliases = {
      ll = "lsd -lah";
    };
  };
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Martin";
        email = "martin@example.com";
      };
      alias = {
        tree = "log --graph --pretty=oneline --abbrev-commit";
      };
      branch = {
        autosetuprebase = "always";
      };
      pull = {
        rebase = true;
      };
      rebase = {
        autoStash = true;
      };
    };
  };
  programs.claude-code = {
    enable = true;
    # Optional: override the default nixpkgs package if using an overlay
    # package = pkgs.claude-code;

    # Optional: global instructions written to ~/.claude/CLAUDE.md
    context = ''
      Always prefer idiomatic Nix expressions and check for flake compatibility.
    '';

    # Optional: settings written to ~/.claude/settings.json
    settings = {
      theme = "dark";
      includeCoAuthoredBy = false;
      permissions = {
        allow = [
          "Bash(git diff:*)"
          "Edit"
        ];
        ask = [ "Bash(git push:*)" ];
        deny = [ "Read(./.env)" ];
      };
    };
  };

  home.packages = with pkgs; [
    ripgrep
    nil
    nixpkgs-fmt
    nodejs
    gcc
    jaq
    lsd # better ls
    ranger
    thunderbird
    obsidian
    avidemux
    pass
    qtpass
    evince
    blueman
    yt-dlp
    gcolor3
    cmatrix
    cbonsai
    sshfs
    transmission_4-gtk
    mpd
    ncmpcpp
    mpc
    timer
    python3
    handbrake
    mgba
    discord
    weechat
    imagemagick
    go-mtpfs
    jdk
    libreoffice-fresh
    ascii-image-converter
    inputs.clown.packages.${pkgs.system}.default
  ];
  services.mpd = {
    enable = true;
    musicDirectory = "${config.home.homeDirectory}/music";
    extraConfig = ''
      audio_output {
        type "pipewire"
        name "PipeWire Output"
      }
    '';
  };
}

{
  lib,
  config,
  pkgs,
  wlib,
  ...
}: let
  # TEMP: Until neovim 0.13 releases
  nvim-nightly = config._module.args.neovim-nightly-overlay or null;

  tree-sitter-jai = pkgs.tree-sitter.buildGrammar {
    language = "jai";
    version = "git";
    src = pkgs.fetchFromGitHub {
      owner = "cpoile";
      repo = "tree-sitter-jai";
      rev = "master";
      sha256 = "sha256-MmhNAXLWbm3U2BAJx/B4zcI+XTpExf0IT1trk5dMzIw=";
    };
  };
in {
  imports = [
    wlib.wrapperModules.neovim
  ];

  # TEMP: Until neovim 0.13 releases
  package = lib.mkIf (nvim-nightly != null)
    nvim-nightly.packages.${pkgs.stdenv.hostPlatform.system}.neovim;

  settings.config_directory = ./nvim;
  specs = {
    general = with pkgs.vimPlugins; [
      onedark-nvim
      lualine-nvim
      gitsigns-nvim

      (pkgs.neovimUtils.grammarToPlugin tree-sitter-jai)
      nvim-treesitter.withAllGrammars
      nvim-treesitter-context
      nvim-ts-context-commentstring
      blink-cmp
      nvim-lspconfig
      lsp_signature-nvim
      trouble-nvim

      vim-illuminate
      nvim-surround
      undotree
      harpoon2
      vim-fugitive
      telescope-nvim
      todo-comments-nvim
    ];
  };

  runtimePkgs = with pkgs; [
    lua-language-server
    clang-tools
    # WARN: currently broken in nixos-unstable
    # ols
    glsl_analyzer
    superhtml
    tinymist
    haskell-language-server
  ];
}

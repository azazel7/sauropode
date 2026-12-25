return {
  {
    "azazel7/vim-tex-fold",
    ft = "tex",
    config = function(_)
      vim.g.tex_flavor = "latex"
      vim.g.tex_fold_ignore_envs = 0
      -- vim.g.tex_fold_additional_envs = ['subfigure']
    end
  }
}

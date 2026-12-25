-- Download themes
return {
  {
    "EdenEast/nightfox.nvim",
    lazy = false,    -- load at startup, since the colorscheme is needed immediately
    priority = 1000, -- load before the other plugins so their highlights see it
    opts = {
      options = {
        transparent = false,
        styles = {
          comments = "italic",
        },
      },
    },
    config = function(_, opts)
      require("nightfox").setup(opts)
      vim.cmd.colorscheme("carbonfox")
    end,
  },
}

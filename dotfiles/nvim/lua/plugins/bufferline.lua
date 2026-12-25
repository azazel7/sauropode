return {
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        offsets = {
          { filetype = "neo-tree", text = "File Explorer", highlight = "Directory", separator = true },
        },
        separator_style = "thin",       -- "slant", "slope", "thick", "thin"
        show_buffer_close_icons = true,
        show_close_icon = false,
        always_show_bufferline = true,
        diagnostics = "nvim_lsp",       -- LazyVim already enables this
      },
    },
  },
}

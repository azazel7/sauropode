return {
  {
    "yetone/avante.nvim",
    enabled = false,
    event = "VeryLazy",
    lazy = false,
    version = false, -- set this to "*" if you want to use release releases
    opts = {
      provider = "copilot", -- Or "openai", "claude" (anthropic), "azure"
      auto_suggestions_provider = "copilot",
    },
    -- If you want to build from source, NixOS needs help compiling the dependencies
    build = "make",
    dependencies = {
      "stevearc/dressing.nvim",
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "hrsh7th/nvim-cmp", -- Optional: for autocompletion
      "nvim-tree/nvim-web-devicons", -- Optional: for icons
      {
        "zbirenbaum/copilot.lua", -- Optional: if using copilot backend
        opts = {
          suggestion = { enabled = false },
          panel = { enabled = false },
        },
      },
    },
  }
}

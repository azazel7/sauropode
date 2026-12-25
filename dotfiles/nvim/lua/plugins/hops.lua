return {
  {
    -- "phaazon/hop.nvim",
    "azazel7/hop.nvim", --Modify to have a hop at the end of words
    cmd = { "HopWordAC", "HopWordBC", "HopWORDAC", "HopWORDBC", "HopEndWordAC", "HopEndWordBC", "HopEndWORDAC", "HopEndWORDBC", },
    keys = {
      { "<leader><leader>w", "<cmd> HopWordAC <CR>", { desc = "EasyMotion w"}},
      { "<leader><leader>b", "<cmd> HopWordBC <CR>", { desc = "EasyMotion b"}},
      { "<leader><leader>W", "<cmd> HopWORDAC <CR>", { desc = "EasyMotion W"}},
      { "<leader><leader>B", "<cmd> HopWORDBC <CR>", { desc = "EasyMotion B"}},
      { "<leader><leader>e", "<cmd> HopEndWordAC <CR>", { desc = "EasyMotion e"}},
      { "<leader><leader>ge", "<cmd> HopEndWordBC <CR>", { desc = "EasyMotion ge"}},
      { "<leader><leader>E", "<cmd> HopEndWORDAC <CR>", { desc = "EasyMotion E"}},
      { "<leader><leader>gE", "<cmd> HopEndWORDBC <CR>", { desc = "EasyMotion gE"}},
    },
    config = function(_)
      require'hop'.setup {}
    end
  }
}


return {
	{
		"folke/trouble.nvim",
		cmd = "Trouble",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			focus = true, -- move the cursor into the list when it opens
			modes = {
				-- symbols outline on the right instead of the default bottom panel
				symbols = {
					win = { position = "right", size = 40 },
				},
			},
		},
		keys = {
			{ "<leader>tx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (workspace)" },
			{ "<leader>tX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Diagnostics (current buffer)" },
			{ "<leader>ts", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols outline" },
			{
				"<leader>tr",
				"<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
				desc = "LSP references / definitions",
			},
			{ "<leader>tl", "<cmd>Trouble loclist toggle<cr>", desc = "Location list" },
			{ "<leader>tq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix list" },
			{ "<leader>tt", "<cmd>Trouble todo toggle<cr>", desc = "Todo comments" },
			{ "<leader>tc", "<cmd>Trouble close<cr>", desc = "Close trouble" },
			{
				"[x",
				function()
					if require("trouble").is_open() then
						require("trouble").prev({ skip_groups = true, jump = true })
					else
						pcall(vim.cmd.cprev)
					end
				end,
				desc = "Previous trouble / quickfix item",
			},
			{
				"]x",
				function()
					if require("trouble").is_open() then
						require("trouble").next({ skip_groups = true, jump = true })
					else
						pcall(vim.cmd.cnext)
					end
				end,
				desc = "Next trouble / quickfix item",
			},
		},
	},
}

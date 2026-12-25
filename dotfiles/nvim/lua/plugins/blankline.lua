return {
	{
		"lukas-reineke/indent-blankline.nvim",
		enabled = true,
		main = "ibl",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			indent = { char = "│" },
		},
		keys = {
			{
				"<leader>cc",
				function()
					local config = { scope = {} }
					config.scope.exclude = { language = {}, node_type = {} }
					config.scope.include = { node_type = {} }
					local node = require("ibl.scope").get(vim.api.nvim_get_current_buf(), config)

					if node then
						local start_row, _, end_row, _ = node:range()
						if start_row ~= end_row then
							vim.api.nvim_win_set_cursor(0, { start_row + 1, 0 })
							vim.cmd("normal! _") -- move to first non-blank character
						end
					end
				end,
				mode = "n",
				desc = "Jump to current context (indent-blankline)",
			},
		},
	},
}

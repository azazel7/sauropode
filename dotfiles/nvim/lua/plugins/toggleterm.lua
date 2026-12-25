return {
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		keys = {
			{ "<A-h>", "<cmd>ToggleTerm direction=horizontal<cr>", mode = { "n", "t" }, desc = "Toggle terminal" },
		},
		opts = {
			size = 15, -- height of the horizontal split
			direction = "horizontal",
			shade_terminals = false,
			start_in_insert = true,
		},
	},
}

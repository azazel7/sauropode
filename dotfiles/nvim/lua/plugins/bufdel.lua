return {
	{
		"ojroques/nvim-bufdel",
		main = "bufdel",
		cmd = { "BufDel", "BufDelAll", "BufDelOthers" },
		keys = {
			{ "<leader>x", "<cmd>BufDel<cr>", desc = "Delete buffer (keep window)" },
			{ "<leader>bo", "<cmd>BufDelOthers<cr>", desc = "Delete other buffers" },
			{ "<leader>bD", "<cmd>BufDelAll<cr>", desc = "Delete all buffers" },
		},
		opts = {
			next = "tabs", -- which buffer to show after deleting, see below
			quit = true, -- don't quit Neovim when the last buffer is deleted
		},
	},
}

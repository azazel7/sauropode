return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "modern", -- "classic", "modern" or "helix"
			delay = 300, -- ms before the popup appears
			icons = {
				mappings = true, -- needs nvim-web-devicons or mini.icons for the icons
			},
			spec = {
				-- group names shown in the popup for your <leader> prefixes
				{ "<leader>b", group = "buffer" },
				{ "<leader>c", group = "code" },
				{ "<leader>f", group = "find / file" },
				{ "<leader>g", group = "git" },
				{ "<leader>u", group = "ui / toggles" },
				{ "<leader>m", group = "marks" },
				{ "<leader>x", group = "diagnostics / lists" },
				{ "[", group = "prev" },
				{ "]", group = "next" },
				{ "g", group = "goto" },
				{ "z", group = "fold / scroll" },
			},
		},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer-local keymaps (which-key)",
			},
		},
	},
}

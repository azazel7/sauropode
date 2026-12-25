return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		event = "VeryLazy",
		init = function()
			vim.g.lualine_laststatus = vim.o.laststatus
			if vim.fn.argc(-1) > 0 then
				vim.o.statusline = " " -- avoid a flash of the default statusline when opening a file
			else
				vim.o.laststatus = 0
			end
		end,
		opts = {
			options = {
				theme = "auto", -- follows the active colorscheme (carbonfox)
				globalstatus = true, -- one statusline for the whole screen instead of one per window
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
				disabled_filetypes = {
					statusline = { "dashboard", "alpha", "starter" },
				},
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = { { "filename", path = 1 } }, -- path = 1 shows the relative path
				lualine_x = { "encoding", "fileformat", "filetype" },
				lualine_y = { "progress" },
				lualine_z = { "location" },
			},
			-- left empty on purpose: lualine leaves the tabline and winbar untouched
			tabline = {},
			winbar = {},
			inactive_winbar = {},
			extensions = { "lazy", "quickfix" },
		},
	},
}

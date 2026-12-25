local function hl(name)
	return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local function set_telescope_highlights()
	local normal = hl("Normal")
	local dark = normal.bg or 0x1a1b26 -- fallback if the theme is transparent
	local lighter = hl("CursorLine").bg or hl("Visual").bg or dark
	local red = hl("DiagnosticError").fg or 0xf7768e
	local green = hl("DiagnosticOk").fg or hl("String").fg or 0x9ece6a
	local blue = hl("Function").fg or 0x7aa2f7

	local groups = {
		TelescopeNormal = { bg = dark },
		TelescopeBorder = { fg = dark, bg = dark },

		TelescopePromptNormal = { bg = lighter },
		TelescopePromptBorder = { fg = lighter, bg = lighter },
		TelescopePromptTitle = { fg = dark, bg = red, bold = true },
		TelescopePromptPrefix = { fg = red, bg = lighter },

		TelescopePreviewTitle = { fg = dark, bg = green, bold = true },
		TelescopeResultsTitle = { fg = dark, bg = dark },

		TelescopeSelection = { bg = lighter },
		TelescopeMatching = { fg = blue, bg = lighter },
	}
	for name, spec in pairs(groups) do
		vim.api.nvim_set_hl(0, name, spec)
	end
end

return {
	{
		"nvim-telescope/telescope.nvim",
		cmd = "Telescope",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		keys = {
			{ "<leader>fw", "<cmd>Telescope live_grep<cr>", desc = "Telescope live grep" },
			{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Telescope find buffers" },
			{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Telescope help pages" },
			{ "<leader>ma", "<cmd>Telescope marks<cr>", desc = "Telescope find marks" },
			{ "<leader>fo", "<cmd>Telescope oldfiles<cr>", desc = "Telescope find oldfiles" },
			{ "<leader>fz", "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "Telescope find in current buffer" },
			{ "<leader>cm", "<cmd>Telescope git_commits<cr>", desc = "Telescope git commits" },
			{ "<leader>gt", "<cmd>Telescope git_status<cr>", desc = "Telescope git status" },
			{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Telescope find files" },
			{
				"<leader>fa",
				function()
					require("telescope.builtin").find_files({ follow = true, no_ignore = true, hidden = true })
				end,
				desc = "Telescope find all files",
			},
		},
		opts = function()
			return {
				defaults = {
					prompt_prefix = " " .. vim.fn.nr2char(0xf002) .. "  ",
					selection_caret = " ",
					entry_prefix = " ",
					sorting_strategy = "ascending",
					layout_strategy = "horizontal",
					layout_config = {
						horizontal = { prompt_position = "top", preview_width = 0.55 },
						width = 0.87,
						height = 0.80,
					},
					results_title = false,
					set_env = { COLORTERM = "truecolor" },
					mappings = {
						n = { ["q"] = require("telescope.actions").close },
					},
				},
				pickers = {
					oldfiles = {
						previewer = false,
						cwd_only = true,
					},
				},
			}
		end,
		config = function(_, opts)
			require("telescope").setup(opts)
			set_telescope_highlights()
			-- re-apply whenever the colorscheme changes
			vim.api.nvim_create_autocmd("ColorScheme", {
				group = vim.api.nvim_create_augroup("TelescopeTheme", { clear = true }),
				callback = set_telescope_highlights,
			})
		end,
	},
}

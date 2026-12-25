return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		lazy = false, -- needed so hijacking directories works at startup
		keys = {
			{
				"<F12>",
				function()
					require("config.gitdiff").neotree("toggle")
				end,
				desc = "Toggle file tree",
			},
			{
				"<leader>e",
				function()
					require("config.gitdiff").neotree("focus", true)
				end,
				desc = "Focus file tree",
			},
			{
				"<leader>E",
				function()
					require("config.gitdiff").neotree("reveal", true)
				end,
				desc = "Reveal current file",
			},
			{
				"<leader>gs",
				function()
					require("config.gitdiff").neotree("action=focus source=git_status", true)
				end,
				desc = "Git changes (sidebar)",
			},
		},

		opts = {
			enable_git_status = true,
			-- source = { "filesystem", display_name = "Files" },
			sources = { "filesystem", "buffers", "git_status" },
			source_selector = {
				winbar = true, -- clickable tab bar at the top of the sidebar only
				sources = {
					{ source = "filesystem", display_name = "Files" },
					{ source = "git_status", display_name = "Git" },
				},
			},

			window = {
				position = "left",
				width = 40,
				mappings = {
					["<cr>"] = "open",
					["o"] = "open",
					["<C-v>"] = "open_vsplit",
					["<C-x>"] = "open_split",
					["<C-t>"] = "open_tabnew",
					["a"] = {
						"add",
						config = { show_path = "none" },
					},
					["d"] = "delete",
					["r"] = "rename",
					["R"] = "refresh",
					["?"] = "show_help",
				},
			},
			filesystem = {
				hijack_netrw_behavior = "open_default",
				bind_to_cwd = true,
				use_libuv_file_watcher = true,
				window = {
					mappings = {
						["o"] = "open",
						-- `o` is a prefix for the "order by" keys, so disable those to avoid a delay
						["oc"] = false,
						["od"] = false,
						["og"] = false,
						["om"] = false,
						["on"] = false,
						["os"] = false,
						["ot"] = false,
						["<C-x>"] = "open_split",
					},
				},

				follow_current_file = {
					enabled = true,
					leave_dirs_open = false,
				},
				filtered_items = {
					visible = true,
					hide_dotfiles = false,
					hide_gitignored = false,
				},
			},
			git_status = {
				window = { mappings = { ["D"] = "open_with_diff" } },
				commands = {
					open_with_diff = function(state)
						local node = state.tree:get_node()
						if node.type ~= "file" then
							return
						end
						local gd = require("config.gitdiff")
						gd.close() -- close the old diff first, so the file opens in the right window
						state.commands["open"](state)
						vim.schedule(function()
							gd.open()
						end)
					end,
				},
			},

			default_component_configs = {
				indent = {
					with_markers = true,
					with_expanders = true,
				},
				git_status = {
					symbols = {
						unstaged = "✗",
						staged = "✓",
						renamed = "➜",
						untracked = "★",
						ignored = "◌",
					},
				},
			},
		},
	},
}

return {
	{
		"neovim/nvim-lspconfig",
		config = function()
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" }, -- Neovim embeds LuaJIT
						diagnostics = { globals = { "vim" } }, -- stop "undefined global vim" warnings
						telemetry = { enable = false },
					},
				},
			})
			vim.lsp.config("nil_ls", {
				settings = {
					["nil"] = {
						formatting = { command = { "nixfmt" } },
					},
				},
			})
			vim.lsp.config("ruff", {
				on_attach = function(client)
					-- let basedpyright own hover; ruff's hover is thinner and would duplicate it
					client.server_capabilities.hoverProvider = false
				end,
			})

			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})

			vim.lsp.enable({
				"lua_ls",
				"html",
				"cssls",
				"ts_ls",
				"jsonls",
				"nil_ls",
				"basedpyright",
				"ruff",
			})
		end,
	},
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				-- types for vim.uv, loaded only when a file mentions it
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
	{
		"mrcjkb/rustaceanvim",
		version = "^6", -- check the README for the current major version
		lazy = false, -- handle internaly
		init = function()
			vim.g.rustaceanvim = {
				server = {
					on_attach = function(_, bufnr)
						-- replacements for rt.hover_actions and rt.code_action_group
						vim.keymap.set("n", "<Leader>h", function()
							vim.cmd.RustLsp({ "hover", "actions" })
						end, { buffer = bufnr, desc = "Rust hover actions" })
						vim.keymap.set("n", "<Leader>w", function()
							vim.cmd.RustLsp("codeAction")
						end, { buffer = bufnr, desc = "Rust code actions" })

						-- inlay hints (replaces tools.inlay_hints / autoSetHints)
						vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
					end,
					default_settings = {
						["rust-analyzer"] = {
							check = { command = "clippy" }, -- run clippy on save
						},
					},
				},
			}
		end,
	},

	-- blink handle completion suggestion
	{
		"saghen/blink.cmp",
		version = "1.*",
		dependencies = { "rafamadriz/friendly-snippets" }, -- optional: ready-made snippets
		event = { "InsertEnter", "CmdlineEnter" },
		opts = {
			keymap = {
				preset = "default",
				["<CR>"] = { "accept", "fallback" }, -- accept the selected suggestion instead of inserting a newline
			},
			appearance = { nerd_font_variant = "mono" },
			completion = {
				documentation = { auto_show = true, auto_show_delay_ms = 300 },
			},
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
				per_filetype = {
					lua = { inherit_defaults = true, "lazydev" }, -- Neovim API completion
					markdown = { inherit_defaults = true, "buffer" },
					text = { inherit_defaults = true, "buffer" },
					json = { inherit_defaults = true, "buffer" },
					jsonc = { inherit_defaults = true, "buffer" },
				},
				providers = {
					lazydev = {
						name = "LazyDev",
						module = "lazydev.integrations.blink",
						score_offset = 100, -- rank lazydev results above the rest
					},
				},
			},
			fuzzy = { implementation = "lua" }, -- avoids the prebuilt Rust binary, see below
		},
	},
}

local function icon(code)
	return vim.fn.nr2char(code) .. "  "
end

return {
	{
		"nvimdev/dashboard-nvim",
		event = "VimEnter",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = function()
			-- local header = {
			-- 	"",
			-- 	"",
			-- 	" ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
			-- 	" ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
			-- 	" ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
			-- 	" ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
			-- 	" ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
			-- 	" ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
			-- 	"",
			-- 	"",
			-- }

			local header = {
				"",
				"",
				"             :=#+                       ",
				"          .=*%#+                        ",
				"        .=***+--=++#%#.                 ",
				"      .=***%%#%%%%%%%#=                 ",
				"     -=-.  *%%%%%###+#%-                ",
				"   .-.     #%*+%%%#%+**.   ..........   ",
				"   -       -##+%%%%#*+::-:.         .-  ",
				"  -          :-=##*++*#*+++        .-.  ",
				"  ........... -++--#%%%*.        .::    ",
				"              ..   %%%%%%*-    .::      ",
				"                  :%%%%#%%%#-:.         ",
				"                  *%%%%##%%%*           ",
				"                  +#*###*+==*-          ",
				"                  -*=  .    +*:         ",
				"                  .##-      -%%.        ",
				"                   =##:     .%%#.       ",
				"                    .:       #@@*       ",
				"                             :*#=       ",
				"",
				"",
			}

			-- TODO add for theme
			-- TODO add to open nix config
			-- TODO add to liste bookmarked locations
			-- TODO fetch todos from my notes if any

			local function item(code, desc, key, action)
				return {
					icon = icon(code),
					icon_hl = "DashboardIcon",
					desc = desc,
					desc_hl = "DashboardDesc",
					key = key,
					key_hl = "DashboardKey",
					key_format = " %s",
					action = action,
				}
			end
			local function footer()
				local stats = require("lazy").stats()
				local ms = math.floor(stats.startuptime * 100 + 0.5) / 100
				return {
					"",
					string.format(
						"Neovim " .. tostring(vim.version()) .. " |  %d/%d plugins in %.2f ms",
						stats.loaded,
						stats.count,
						ms
					),
				}
			end
			-- the footer is computed when the dashboard first draws, which is before lazy.nvim
			-- has finished measuring startup, so redraw it once startup is complete
			vim.api.nvim_create_autocmd("User", {
				pattern = "LazyVimStarted",
				once = true,
				callback = function()
					if vim.bo.filetype == "dashboard" then
						pcall(vim.cmd, "Dashboard")
					end
				end,
			})

			return {
				theme = "doom",
				hide = { statusline = true, tabline = true, winbar = true },
				config = {
					header = header,
					center = {
						item(0xf15b, "New file", "n", "ene | startinsert"),
						item(0xf002, "Find file", "f", "Telescope find_files"),
						item(0xf1da, "Recent files", "r", "Telescope oldfiles"),
						item(0xf0f6, "Find text", "g", "Telescope live_grep"),
						item(0xf013, "Nvim Config", "c", "edit " .. vim.fn.stdpath("config") .. "/init.lua"),
						item(0xf0ad, "Lazy", "l", "Lazy"),
						item(0xf11c, "Shortcuts", "?", function()
							require("which-key").show({ global = true })
						end),
						item(0xf011, "Quit", "q", "qa"),
					},
					footer = footer,
				},
			}
		end,
	},
}

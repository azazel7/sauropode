return {
	{
		"rcarriga/nvim-notify",
		enable = false,
		event = "VeryLazy",
		opts = {
			timeout = 3000,
			stages = "fade", -- or "static" to disable animations
			render = "compact",
			max_height = function()
				return math.floor(vim.o.lines * 0.5)
			end,
			max_width = function()
				return math.floor(vim.o.columns * 0.5)
			end,
		},
		config = function(_, opts)
			local notify = require("notify")
			notify.setup(opts)
			vim.notify = notify -- route all vim.notify() calls through it
		end,
		keys = {
			{
				"<leader>un",
				function()
					require("notify").dismiss({ silent = true, pending = true })
				end,
				desc = "Dismiss notifications",
			},
			{ "<leader>fn", "<cmd>Telescope notify<cr>", desc = "Notification history" },
		},
	},
}

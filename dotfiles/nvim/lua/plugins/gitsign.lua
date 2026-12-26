return {
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			signs = {
				add = { text = "▎" },
				change = { text = "▎" },
				delete = { text = "" },
				topdelete = { text = "" },
				changedelete = { text = "▎" },
			},
			current_line_blame = false, -- toggle with <leader>gbb below
			attach_to_untracked = true, -- otherwise on_attach (and all <leader>gh keymaps) never fires on new files
			on_attach = function(bufnr)
				local gs = require("gitsigns")
				local gd = require("config.gitdiff")
				local function map(mode, lhs, rhs, desc)
					vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
				end

				-- navigate
				map("n", "]h", function()
					gs.nav_hunk("next")
				end, "Next hunk")
				map("n", "[h", function()
					gs.nav_hunk("prev")
				end, "Prev hunk")

				-- diff view (side by side)
				map("n", "<leader>ghd", function()
					gd.toggle()
				end, "Toggle diff vs index")
				map("n", "<leader>ghD", function()
					gd.toggle("HEAD")
				end, "Toggle diff vs HEAD")
				map("n", "<leader>ghf", gd.toggle_follow, "Diff: follow / close on buffer change")

				-- stage / revert chunks, or only selected lines in visual mode
				map("n", "<leader>ghs", gs.stage_hunk, "Stage hunk")
				map("v", "<leader>ghs", function()
					gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, "Stage selected lines")
				map("n", "<leader>ghr", gs.reset_hunk, "Revert hunk")
				map("v", "<leader>ghr", function()
					gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, "Revert selected lines")
				map("n", "<leader>ghu", gs.undo_stage_hunk, "Undo stage hunk")
				map("n", "<leader>ghS", gs.stage_buffer, "Stage whole file")
				map("n", "<leader>ghA", function()
					vim.system({ "git", "add", "--", vim.api.nvim_buf_get_name(bufnr) }, {}, function(res)
						vim.schedule(function()
							if res.code == 0 then
								vim.notify("git add: " .. vim.fn.fnamemodify(vim.api.nvim_buf_get_name(bufnr), ":."))
								require("gitsigns").refresh()
							else
								vim.notify("git add failed: " .. (res.stderr or ""), vim.log.levels.ERROR)
							end
						end)
					end)
				end, "Track file (git add)")
				map("n", "<leader>ghp", gs.preview_hunk, "Preview hunk")

				-- blame
				map("n", "<leader>ghb", function()
					gs.blame_line({ full = true })
				end, "Blame line")
				map("n", "<leader>ghB", gs.toggle_current_line_blame, "Toggle inline blame")
			end,
		},
	},
}

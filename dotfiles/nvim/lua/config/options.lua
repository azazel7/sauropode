vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"
-- disable beeps
vim.opt.errorbells = false
vim.opt.visualbell = false

-- ignore mounted path when searching recent files
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		vim.v.oldfiles = vim.tbl_filter(function(path)
			-- Add any mount prefixes that can hang when disconnected
			-- return not path:match("^/mnt/") and not path:match("^/run/user/%d+/gvfs")
			return not path:match("^/media/")
		end, vim.v.oldfiles)
	end,
})

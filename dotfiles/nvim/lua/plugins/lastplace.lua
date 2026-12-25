return {
	{
		"farmergreg/vim-lastplace",
		event = "BufRead",
		config = function()
			vim.g.lastplace_ignore = "gitcommit,gitrebase,svn,hgcommit"
			vim.g.lastplace_ignore_buftype = "quickfix,nofile,help"
		end,
	},
}

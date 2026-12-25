local M = {}

-- on buffer change: true = diff the new buffer too, false = just close the diff
M.follow = true

local diffed_buf = nil

local function is_gitsigns_buf(buf)
	return vim.api.nvim_buf_get_name(buf):match("^gitsigns://") ~= nil
end

local function gitsigns_wins()
	local wins = {}
	for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
		if is_gitsigns_buf(vim.api.nvim_win_get_buf(win)) then
			table.insert(wins, win)
		end
	end
	return wins
end

function M.is_active()
	return #gitsigns_wins() > 0
end

-- close the diff completely: the gitsigns window and diff mode everywhere
function M.close()
	for _, win in ipairs(gitsigns_wins()) do
		if #vim.api.nvim_tabpage_list_wins(0) > 1 then
			pcall(vim.api.nvim_win_close, win, true)
		end
	end
	vim.cmd("diffoff!")
	diffed_buf = nil
end

-- open a diff for the current buffer; base = nil (index) or "HEAD"
function M.open(base)
	local buf = vim.api.nvim_get_current_buf()
	if is_gitsigns_buf(buf) or vim.bo[buf].buftype ~= "" then
		return
	end
	M.close() -- never stack a second diff on top of an existing one
	diffed_buf = buf
	require("gitsigns").diffthis(base)
end

function M.toggle(base)
	if M.is_active() then
		M.close()
	else
		M.open(base)
	end
end

function M.toggle_follow()
	M.follow = not M.follow
	vim.notify("Diff on buffer change: " .. (M.follow and "follow" or "close"))
end

-- if the cursor is in the diff's read-only window, move to the real file window
function M.leave_window()
	if not is_gitsigns_buf(vim.api.nvim_get_current_buf()) then
		return
	end
	for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
		local b = vim.api.nvim_win_get_buf(win)
		if not is_gitsigns_buf(b) and vim.bo[b].buftype == "" then
			vim.api.nvim_set_current_win(win)
			return
		end
	end
end

-- run a :Neotree command safely, optionally moving the cursor into the tree
function M.neotree(cmd, focus)
	M.leave_window()
	vim.cmd("Neotree " .. cmd)
	if focus then
		vim.defer_fn(function()
			for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
				if vim.bo[vim.api.nvim_win_get_buf(win)].filetype == "neo-tree" then
					vim.api.nvim_set_current_win(win)
					return
				end
			end
		end, 50)
	end
end

function M.setup()
	vim.api.nvim_create_autocmd("BufEnter", {
		group = vim.api.nvim_create_augroup("GitDiffFollow", { clear = true }),
		callback = function(ev)
			local buf = ev.buf
			if not M.is_active() then
				diffed_buf = nil
				return
			end
			-- ignore the diffed file itself, the gitsigns buffer, neo-tree, terminals...
			if buf == diffed_buf or is_gitsigns_buf(buf) or vim.bo[buf].buftype ~= "" then
				return
			end
			vim.schedule(function()
				if not vim.api.nvim_buf_is_valid(buf) then
					return
				end
				local follow = M.follow
				M.close()
				if follow and vim.api.nvim_get_current_buf() == buf then
					pcall(M.open)
				end
			end)
		end,
	})
end

return M

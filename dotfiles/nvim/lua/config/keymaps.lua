vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- start my config
map("i", "<C-b>", "<ESC>^i", { desc = "move beginning of line" })
map("i", "<C-e>", "<End>", { desc = "move end of line" })

map("n", "<F7>", "<cmd>noh<CR>", { desc = "general clear highlights" })

map("n", "<C-o>", ":e ", { desc = "Open a file" })
map("i", "<C-o>", "<ESC>:e ", { desc = "Open a file" })

map("n", "<F8>", "<cmd>w<CR>", { desc = "file save" })
map("n", "<C-a>", "<cmd>%y+<CR>", { desc = "file copy whole" })

map("n", "<F3>", "<cmd>set nu!<CR>", { desc = "toggle line number" })

map("n", "<F9>", "<cmd> set invpaste paste?<CR>", { desc = "Toggle Paste Mode" })
map("i", "<F9>", "<cmd> set invpaste paste?<CR>", { desc = "Toggle Paste Mode" })

-- Buffers
-- buffer deletes are handled in the plugin bufdel
map("n", "<tab>", "<cmd>bnext<CR>", { desc = "buffer goto next" })
map("n", "<C-l>", "<cmd>bnext<CR>", { desc = "buffer goto next" })

map("n", "<C-tab>", "<cmd>bprevious<CR>", { desc = "buffer goto prev" })
map("n", "<C-h>", "<cmd>bprevious<CR>", { desc = "buffer goto prev" })

-- Useless
map("n", "è", "`")
map("n", "é", "~")
map("n", "à", "@")

-- Disable
map("n", "Q", "")
map("n", "q:", "")

map("n", "<leader><leader>f", "<cmd> :set foldmethod=syntax <CR>", { desc = "Activate Fold Syntax" })

-- terminal
map("t", "<C-x>", "<C-\\><C-N>", { desc = "terminal escape terminal mode" })

map("t", "<C-x>", "<C-\\><C-N>", { desc = "terminal escape terminal mode" })

-- better indenting
map("x", "<", "<gv")
map("x", ">", ">gv")

-- better up-down command search
-- When pressing up or down in command, it search for command starting with the already typed text.
-- make ctrl-n or ctrl-p work the same
map("c", "<C-n>", function()
	return vim.fn.wildmenumode() ~= 0 and "<C-n>" or "<Down>"
end, { expr = true })

map("c", "<C-p>", function()
	return vim.fn.wildmenumode() ~= 0 and "<C-p>" or "<Up>"
end, { expr = true })

vim.keymap.set(
	"n",
	"<leader>m",
	":<C-u><C-r><C-r>='let @'. v:register .' = '. string(getreg(v:register))<CR><C-f><Left>",
	{ remap = false }
)
-- formatting
-- map({ "n", "x" }, "<leader>cf", function()
--   LazyVim.format({ force = true })
-- end, { desc = "Format" })
-- map("n", "<leader>s", "<cmd>NvCheatsheet<CR>", { desc = "toggle nvcheatsheet" })

-- global lsp mappings
-- map("n", "<leader>fm", function()
--   require("conform").format { lsp_fallback = true }
-- end, { desc = "format files" })
-- map("n", "<leader>ds", vim.diagnostic.setloclist, { desc = "lsp diagnostic loclist" })
-- map("n", "<leader>w", "<cmd> lua vim.lsp.buf.format()<CR><cmd>w<CR>", { desc = "Format Rust" })

-- telescop
-- map("n", "<leader>fv", "<cmd>lua require(\"telescope.builtin\").find_files({cwd=\"~/.config/nvim\"})<CR>", { desc = "Telescope in Nvim config"})
-- ////////////////////////

map("n", "<leader>cc", function()
	vim.notify("Hello ", "info", { id = "test" })
end, { desc = "This is a test" })

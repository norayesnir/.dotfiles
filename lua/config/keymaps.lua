vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- Reset unwanted keymaps
vim.keymap.set("", "q", "")
vim.keymap.set("", "gt", "")
vim.keymap.set("", "gT", "")

-- Reset window navigation
vim.keymap.set({ "n", "t" }, "<C-h>", "")
vim.keymap.set({ "n", "t" }, "<C-j>", "")
vim.keymap.set({ "n", "t" }, "<C-k>", "")
vim.keymap.set({ "n", "t" }, "<C-l>", "")

-- Reset terminal navigation
vim.keymap.set("t", "<C-w>", "<C-w>")

-- Remap macro record key
vim.keymap.set("n", "Q", "q")

-- Save, close, quit
vim.keymap.set("n", "<leader>w", ":write<CR>")
vim.keymap.set("n", "<leader>wa", ":wa<CR>")
vim.keymap.set("n", "<leader>q", ":q<CR>")
vim.keymap.set("n", "<leader>qq", ":q!<CR>")

-- Delete is not cut
vim.keymap.set({ "n", "x" }, "d", '"_d')
vim.keymap.set({ "n", "x" }, "D", '"_D')
vim.keymap.set({ "n", "x" }, "x", '"_x')
vim.keymap.set({ "n", "x" }, "X", '"_X')

-- Cut using x
vim.keymap.set({ "n", "x" }, "x", "d")
vim.keymap.set("n", "xx", "dd")
vim.keymap.set({ "n", "x" }, "X", "D")

-- Move visual selection
vim.keymap.set("v", "K", ":m '<-2<CR>gv-gv")
vim.keymap.set("v", "J", ":m '>+1<CR>gv-gv")

-- Move pageup/down with centered cursor (Super key: Command on Mac, Ctrl on Windows)
vim.keymap.set("n", "<D-d>", "<C-d>zz")
vim.keymap.set("n", "<D-u>", "<C-u>zz")

-- Keep search terms in middle
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Allows yank for use outside of nvim
vim.keymap.set("n", "<leader>y", '"+y')
vim.keymap.set("v", "<leader>y", '"+y')
vim.keymap.set("v", "<leader>Y", '"+Y')

-- Select file
vim.keymap.set("n", "vig", "<cmd>normal! ggVG<cr>")

-- Delete a word backwards
vim.keymap.set("n", "db", 'vb"_d', { desc = "Delete a word backwards" })

-- Switch TMUX sessions (Super key: Command on Mac, Ctrl on Windows)
vim.keymap.set("n", "<D-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")

-- Format code in buffer
vim.keymap.set("n", "<leader>f", function()
	require("conform").format({ async = false, lsp_format = "fallback" })
end, { desc = "Format buffer with Conform" })

-- Replace hovered word with %s/...
vim.keymap.set("n", "<leader>s", ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>")

-- Visual paste without yanking
vim.keymap.set("x", "p", '"_dP')

-- Enhance Enter
vim.keymap.set({ "n", "i" }, "<D-Enter>", function()
	local row, col = unpack(vim.api.nvim_win_get_cursor(0))
	vim.api.nvim_put({ "" }, "l", true, true)
	vim.api.nvim_win_set_cursor(0, { row + 1, col })
end)

vim.keymap.set({ "n", "i" }, "<S-D-Enter>", function()
	local row, col = unpack(vim.api.nvim_win_get_cursor(0))
	vim.api.nvim_put({ "" }, "l", false, true)
	vim.api.nvim_win_set_cursor(0, { row, col })
end)

-- Better ^ / $
vim.keymap.set({ "n", "i", "v" }, "<S-D-h>", function()
	vim.cmd("normal! ^")
end, { desc = "Better ^" })
vim.keymap.set({ "n", "v" }, "<S-D-l>", "g_", { desc = "Better $" })
vim.keymap.set("i", "<S-D-l>", "<End>", { desc = "Better $" })

-- Scroll window one line up/down (insert mode)
vim.keymap.set("i", "<D-e>", "<C-x><C-e>")
vim.keymap.set("i", "<D-y>", "<C-x><C-y>")

-- Undo (Super key: Command+Z on Mac, Ctrl+Z on Windows)
vim.keymap.set("", "<D-z>", function()
	vim.cmd("undo")
end, { desc = "Undo" })

-- Duplicate lines logic
local function duplicate_lines(direction)
	local startline = vim.fn.line("v")
	local endline = vim.fn.getcurpos()[2]

	if startline > endline then
		startline, endline = endline, startline
	end

	local texts = vim.api.nvim_buf_get_lines(0, startline - 1, endline, true)

	if direction == "up" then
		vim.api.nvim_buf_set_lines(0, endline, endline, true, texts)
	elseif direction == "down" then
		vim.api.nvim_buf_set_lines(0, startline, startline + 1, true, texts)
	end
end

-- Copy lines
vim.keymap.set("n", "<S-M-j>", ":copy.<CR>")
vim.keymap.set("n", "<S-M-k>", ":copy.-1<CR>")
vim.keymap.set("v", "<S-M-j>", ":copy.-v:count<CR>gv")
vim.keymap.set("v", "<S-M-k>", function()
	duplicate_lines("up")
end)

-- Open lazygit
vim.keymap.set("n", "<leader>gg", ":LazyGit<CR>")

-- Neotree
vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", { desc = "Open Neotree" })

-- Claude code
vim.keymap.set("n", "<leader>cp", "<cmd>ClaudeCode<CR>", { desc = "Toggle Claude Code" })

-- Window navigation (Super + HJKL)
vim.keymap.set("n", "<D-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<D-j>", "<C-w>j", { desc = "Move to below window" })
vim.keymap.set("n", "<D-k>", "<C-w>k", { desc = "Move to above window" })
vim.keymap.set("n", "<D-l>", "<C-w>l", { desc = "Move to right window" })

-- Harpoon (ThePrimeagen keybindings, Super key: Command on Mac, Ctrl on Windows)
vim.keymap.set("n", "<leader>a", function()
	require("harpoon.mark").add_file()
end, { desc = "Harpoon: Add file" })
vim.keymap.set("n", "<D-e>", function()
	require("harpoon.ui").toggle_quick_menu()
end, { desc = "Harpoon: Open quick menu" })
vim.keymap.set("n", "<D-1>", function()
	require("harpoon.ui").nav_file(1)
end, { desc = "Harpoon: Navigate to file 1" })
vim.keymap.set("n", "<D-2>", function()
	require("harpoon.ui").nav_file(2)
end, { desc = "Harpoon: Navigate to file 2" })
vim.keymap.set("n", "<D-3>", function()
	require("harpoon.ui").nav_file(3)
end, { desc = "Harpoon: Navigate to file 3" })
vim.keymap.set("n", "<D-4>", function()
	require("harpoon.ui").nav_file(4)
end, { desc = "Harpoon: Navigate to file 4" })

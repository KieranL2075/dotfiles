-- Run setup.vim for vim setup
--[[

linit.luaocal currentFile = debug.getinfo(1,"S").source:sub(2)
local currentDir = currentFile:match("(.*/)")

vim.cmd('source'..currentDir..'setup.vim')
--]]

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.cmd("cnoreabbrev W w")

vim.o.foldmethod = "indent"
vim.g.have_nerd_font = true
-- Make line numbers default
vim.opt.number = true
vim.opt.relativenumber = true
-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = "a"
-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false
vim.opt.guifont = "Inter:h14"
-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.schedule(function()
	vim.opt.clipboard = "unnamedplus"
end)
-- Enable break indent
vim.opt.breakindent = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4

vim.opt.cindent = true
-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"
-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true

local space = " "
vim.opt.listchars:append({
	tab = "│" .. space,
	multispace = space,
	lead = " ",
	trail = space,
	nbsp = space,
})
-- vim.opt.listchars = { tab = "|", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type!
vim.opt.inccommand = "split"

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 12

vim.opt.tabstop = 4 -- Default tab width (in spaces)
vim.opt.shiftwidth = 4 -- Default indentation width (in spaces)
vim.opt.softtabstop = 4 -- Default soft tab stop (in spaces)

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`

vim.keymap.set("n", "U", "<C-r>", { desc = "Redo" })
vim.keymap.set("n", "-", "<cmd>foldclose<CR>", { desc = "Close fold" })
vim.keymap.set("n", "=", "<cmd>foldopen<CR>", { desc = "Open fold" })
vim.keymap.set("n", "_", "zM", { desc = "Close all folds" })
vim.keymap.set("n", "+", "zR", { desc = "Open all folds" })
vim.opt.hlsearch = true
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("i", "jj", "<Esc>")
vim.keymap.set("i", "kk", "<Esc>")
vim.keymap.set("n", "J", "Lzz")
vim.keymap.set("n", "K", "Hzz")
vim.keymap.set("n", "j", "jzz")
vim.keymap.set("n", "k", "kzz")
vim.keymap.set("n", "H", "0")
vim.keymap.set("n", "L", "$")
vim.keymap.set("v", "H", "0")
vim.keymap.set("v", "L", "$")
vim.keymap.set("n", "Q", "<C-w><C-v>")
vim.keymap.set("n", "<C-x>", "<C-w><C-q>")
vim.keymap.set("n", "<A-k>", "<C-w><C->>")
vim.keymap.set("n", "<A-j>", "<C-w><C-<>")
vim.keymap.set("i", '"', '""<Esc>i')
vim.keymap.set("i", "(", "()<Esc>i")
vim.keymap.set("i", "{", "{}<Esc>i")
vim.keymap.set("i", "<CR>", function()
	local line = vim.api.nvim_get_current_line()
	local col = vim.api.nvim_win_get_cursor(0)[2] + 1 -- Adjust for 1-based indexing

	-- Define matching pairs
	local pairs = {
		["{"] = "}",
		["("] = ")",
		["["] = "]",
	}

	-- Get current and next character
	local before = line:sub(col - 1, col - 1)
	local after = line:sub(col, col)

	-- Check if the cursor is inside any bracket pair
	if pairs[before] == after then
		return "<CR><Esc>O"
	else
		return "<CR>"
	end
end, { expr = true })
vim.keymap.set("i", "[", "[]<Esc>i")
vim.keymap.set("i", "<", "<><Esc>i")
vim.keymap.set("i", "'", "''<Esc>i")
vim.keymap.set("n", "<Leader>g", ":Neogit cwd=%:p:h<CR>")
vim.keymap.set("n", "<C-/>", "gcc", { remap = true, desc = "Toggle comment (gcc) with Alt+X" })
vim.keymap.set("x", "<C-/>", "gc", { remap = true, desc = "Toggle comment on selected lines" })
vim.keymap.set("n", "<Leader>T", function()
	-- Set the VIM_DIR environment variable to the current file's directory
	vim.fn.setenv("VIM_DIR", vim.fn.expand("%:p:h"))
	print(vim.fn.getenv("VIM_DIR"))
	-- Open a terminal and change to the VIM_DIR directory
	vim.cmd("terminal")
	vim.fn.chdir(vim.fn.getenv("VIM_DIR"))
end, { desc = "Open terminal in current file's directory" })

-- Map 'i' to print the current line number and then behave like the normal 'i'
vim.keymap.set("n", "I", function()
	local line_number = vim.fn.line(".")
	local lineContents = vim.fn.getline(line_number)
	local line_prev
	for x = 1, line_number do
		line_prev = vim.fn.getline(line_number - x)
		if line_prev ~= "" then
			break
		end
	end
	local leading_tabs = line_prev:match("^(\t*)") -- Match leading tabs at the start of the line
	-- Simulate pressing 'i' to enter insert mode
	vim.api.nvim_feedkeys("I", "n", true)
	if lineContents == "" then
		for _ = 1, #leading_tabs do
			vim.api.nvim_feedkeys("\t", "n", true) -- Simulate a tab press to move the cursor
		end
	else
		-- Simulate moving the cursor by the number of leading tabs (tab_count)
		local current_cursor = vim.api.nvim_win_get_cursor(0) -- Get current cursor position (row, col)
		-- Move the cursor by the number of leading tabs (tab_count)
		vim.api.nvim_win_set_cursor(0, { current_cursor[1], current_cursor[2] + #leading_tabs })
	end
end)
-- If the DAP UI specifically is highlighting the active debug line too dark:
vim.api.nvim_set_hl(0, "DapStoppedLine", { bg = "#2e62c4", ctermbg = 238 })
vim.api.nvim_set_hl(0, "DapStopped", { bg = "#2e62c4", ctermbg = 238 })

vim.keymap.set("n", "i", "i")
vim.keymap.set("n", "<leader>F", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

vim.keymap.set("n", "<leader>q", ":split term://$SHELL<CR>i", { desc = "Split Terminal horizontally" })
vim.keymap.set("n", "<leader>Q", ":vsplit term://$SHELL<CR>i", { desc = "Split Terminal horizontally" })

vim.keymap.set("n", "<C-s>", ":vsplit<CR>", { desc = "Duplicate Window into Virtical split" })
-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- vim.keymap.set("n", "<leader>bf", ":Neotree buffers reveal float<CR>", {})
vim.keymap.set("n", "<Leader><CR>", ":Neotree toggle float<CR>", {})
vim.keymap.set("n", "<Leader><tab>", ":Neotree toggle left<CR>", {})
-- LSP keybinds

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})
vim.api.nvim_create_autocmd("VimLeavePre", {
	callback = function()
		vim.cmd("silent !rm -f ~/.local/state/nvim/swap/*.swp")
		if vim.bo.filetype == "gitcommit" then
			return
		end
		vim.cmd("mksession! .session.vim")
	end,
})

-- vim.api.nvim_create_autocmd("VimEnter", {
-- 	callback = function()
-- 		local session_file = ".session.vim"
--
-- 		-- Check if a session file exists in the current directory
-- 		if vim.fn.filereadable(session_file) == 1 then
-- 			-- Case 1: Opened with `nvim` (0 args) and session exists
-- 			if vim.fn.argc() == 0 then
-- 				vim.cmd("source " .. session_file)
--
-- 			-- Case 2: Opened with `nvim .` (1 arg, and it's a directory)
-- 			elseif vim.fn.argc() == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
-- 				local target_dir = vim.fn.argv(0)
-- 				vim.cmd("cd " .. target_dir)
-- 				vim.cmd("source " .. session_file)
-- 			end
-- 		end
-- 	end,
-- })
--

-- ============================================================================
-- TABS
-- ============================================================================
local tab_menu_win = nil
local tab_menu_buf = nil
local tab_items = {}
local selected_idx = 1

local function get_tab_label(tabnr)
	local win = vim.api.nvim_tabpage_get_win(tabnr)
	local buf = vim.api.nvim_win_get_buf(win)
	local name = vim.api.nvim_buf_get_name(buf)
	local short = name == "" and "[No Name]" or vim.fn.fnamemodify(name, ":t")
	local mod = vim.bo[buf].modified and " [+]" or ""
	return string.format("Tab %d: %s%s", tabnr, short, mod)
end

local function close_tab_menu()
	if tab_menu_win and vim.api.nvim_win_is_valid(tab_menu_win) then
		vim.api.nvim_win_close(tab_menu_win, true)
	end
	if tab_menu_buf and vim.api.nvim_buf_is_valid(tab_menu_buf) then
		vim.api.nvim_buf_delete(tab_menu_buf, { force = true })
	end
	tab_menu_win = nil
	tab_menu_buf = nil
end

local function render_tab_menu()
	if not tab_menu_buf or not vim.api.nvim_buf_is_valid(tab_menu_buf) then
		return
	end
	local lines = {}
	for i, item in ipairs(tab_items) do
		local prefix = (i == selected_idx) and "▶ " or "  "
		table.insert(lines, prefix .. item.label)
	end
	vim.bo[tab_menu_buf].modifiable = true
	vim.api.nvim_buf_set_lines(tab_menu_buf, 0, -1, false, lines)
	vim.bo[tab_menu_buf].modifiable = false

	if tab_menu_win and vim.api.nvim_win_is_valid(tab_menu_win) then
		vim.api.nvim_win_set_cursor(tab_menu_win, { selected_idx, 0 })
	end
end

local function cycle_tab_menu(delta)
	if #tab_items == 0 then
		return
	end
	selected_idx = ((selected_idx - 1 + delta) % #tab_items) + 1
	render_tab_menu()
end

local function confirm_tab_menu()
	local chosen = tab_items[selected_idx]
	close_tab_menu()
	if chosen and vim.api.nvim_tabpage_is_valid(chosen.tabnr) then
		vim.api.nvim_set_current_tabpage(chosen.tabnr)
	end
end

local function open_or_cycle_tabs()
	if tab_menu_win and vim.api.nvim_win_is_valid(tab_menu_win) then
		cycle_tab_menu(1)
		return
	end

	tab_items = {}
	local current_tab = vim.api.nvim_get_current_tabpage()
	selected_idx = 1

	for idx, tabnr in ipairs(vim.api.nvim_list_tabpages()) do
		table.insert(tab_items, { tabnr = tabnr, label = get_tab_label(tabnr) })
		if tabnr == current_tab then
			selected_idx = idx
		end
	end

	if #tab_items > 1 then
		selected_idx = (selected_idx % #tab_items) + 1
	end

	local width = 36
	for _, item in ipairs(tab_items) do
		width = math.max(width, #item.label + 6)
	end
	local height = #tab_items

	tab_menu_buf = vim.api.nvim_create_buf(false, true)
	vim.bo[tab_menu_buf].bufhidden = "wipe"
	vim.bo[tab_menu_buf].filetype = "TabSwitcher"

	tab_menu_win = vim.api.nvim_open_win(tab_menu_buf, true, {
		relative = "editor",
		row = math.floor((vim.o.lines - height) / 2),
		col = math.floor((vim.o.columns - width) / 2),
		width = width,
		height = height,
		style = "minimal",
		border = "rounded",
		title = " Tabs (<Tab> cycle, <CR> open) ",
		title_pos = "center",
	})

	local opts = { buffer = tab_menu_buf, silent = true, nowait = true }
	vim.keymap.set("n", "<Tab>", function()
		cycle_tab_menu(1)
	end, opts)
	vim.keymap.set("n", "<S-Tab>", function()
		cycle_tab_menu(-1)
	end, opts)
	vim.keymap.set("n", "<CR>", confirm_tab_menu, opts)
	vim.keymap.set("n", "<Esc>", close_tab_menu, opts)
	vim.keymap.set("n", "q", close_tab_menu, opts)

	render_tab_menu()
end

vim.keymap.set({ "n", "i", "t" }, "<C-Tab>", function()
	if vim.fn.mode() == "t" then
		vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, false, true), "n", false)
	end
	open_or_cycle_tabs()
end, { desc = "Open/cycle tab switcher menu" })

-- ============================================================================
-- LAZY
-- ============================================================================

local lazy_dir = vim.fn.expand("~/dotfiles/nvim/lua/")

dofile(vim.fn.expand(lazy_dir .. "lazy.lua"))
-- require(lazy_dir.."lazy.lua")

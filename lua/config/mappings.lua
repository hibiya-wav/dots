local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- ============================================================================
-- GENERAL KEYBINDINGS
-- ============================================================================

-- Better escape
keymap.set("i", "jk", "<ESC>", opts)

-- Save and quit
keymap.set("n", "<leader>w", ":w<CR>", opts)
keymap.set("n", "<leader>q", ":q<CR>", opts)
keymap.set("n", "<leader>Q", ":qa!<CR>", opts)

-- Clear search highlights
keymap.set("n", "<ESC>", ":nohl<CR>", opts)

-- Better window navigation
keymap.set("n", "<C-h>", "<C-w>h", opts)
keymap.set("n", "<C-j>", "<C-w>j", opts)
keymap.set("n", "<C-k>", "<C-w>k", opts)
keymap.set("n", "<C-l>", "<C-w>l", opts)

-- Resize windows
keymap.set("n", "<C-Up>", ":resize +2<CR>", opts)
keymap.set("n", "<C-Down>", ":resize -2<CR>", opts)
keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Move text up and down
keymap.set("n", "<A-j>", ":m .+1<CR>==", opts)
keymap.set("n", "<A-k>", ":m .-2<CR>==", opts)
keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)
keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)

-- Better indenting
keymap.set("v", "<", "<gv", opts)
keymap.set("v", ">", ">gv", opts)

-- Keep cursor centered when scrolling
keymap.set("n", "<C-d>", "<C-d>zz", opts)
keymap.set("n", "<C-u>", "<C-u>zz", opts)

-- ============================================================================
-- PLUGIN KEYBINDINGS
-- ============================================================================

-- nvim-tree (File Explorer)
keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", opts)
keymap.set("n", "<leader>ef", ":NvimTreeFocus<CR>", opts)
keymap.set("n", "<leader>ec", ":NvimTreeCollapse<CR>", opts)

-- Telescope (Fuzzy Finder)
keymap.set("n", "<leader>ff", ":Telescope find_files<CR>", opts)
keymap.set("n", "<leader>fg", ":Telescope live_grep<CR>", opts)
keymap.set("n", "<leader>fb", ":Telescope buffers<CR>", opts)
keymap.set("n", "<leader>fh", ":Telescope help_tags<CR>", opts)
keymap.set("n", "<leader>fo", ":Telescope oldfiles<CR>", opts)
keymap.set("n", "<leader>fs", ":Telescope grep_string<CR>", opts)

-- Barbar (Buffer management)
keymap.set("n", "<Tab>", ":BufferNext<CR>", opts)
keymap.set("n", "<S-Tab>", ":BufferPrevious<CR>", opts)
keymap.set("n", "<leader>x", ":BufferClose<CR>", opts)
keymap.set("n", "<leader>bp", ":BufferPick<CR>", opts)
keymap.set("n", "<leader>bP", ":BufferPin<CR>", opts)
keymap.set("n", "<leader>bc", ":BufferCloseAllButCurrent<CR>", opts)

-- UndoTree
keymap.set("n", "<leader>u", ":UndotreeToggle<CR>", opts)

-- Zen Mode
keymap.set("n", "<leader>z", ":ZenMode<CR>", opts)

-- FTerm (Floating Terminal)
keymap.set("n", "<A-t>", '<CMD>lua require("FTerm").toggle()<CR>', opts)
keymap.set("t", "<A-t>", '<C-\\><C-n><CMD>lua require("FTerm").toggle()<CR>', opts)

-- Git (Gitsigns)
keymap.set("n", "<leader>gp", ":Gitsigns preview_hunk<CR>", opts)
keymap.set("n", "<leader>gb", ":Gitsigns blame_line<CR>", opts)
keymap.set("n", "<leader>gr", ":Gitsigns reset_hunk<CR>", opts)
keymap.set("n", "<leader>gd", ":Gitsigns diffthis<CR>", opts)

-- ============================================================================
-- LSP KEYBINDINGS (set in lazy.lua on_attach, listed here for reference)
-- ============================================================================
-- K              = Hover documentation
-- gd             = Go to definition
-- gD             = Go to declaration
-- gi             = Go to implementation
-- gr             = Show references
-- <C-k>          = Signature help (normal & insert mode)
-- <leader>rn     = Rename symbol
-- <leader>ca     = Code action
-- <leader>f      = Format document
-- [d             = Previous diagnostic
-- ]d             = Next diagnostic
-- <leader>d      = Show diagnostic float
-- <leader>q      = Diagnostic quickfix list


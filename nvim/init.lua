-- Leader key: the prefix for your own shortcuts. Must be set before plugins.
vim.g.mapleader = " "

---------------------------------------------------------------- Options
local o = vim.opt
o.number = true             -- line numbers
o.relativenumber = true     -- relative to the cursor, for jumps like 5j
o.signcolumn = "yes"        -- keep the left column so text doesn't shift
o.cursorline = true
o.scrolloff = 8             -- keep 8 lines visible around the cursor
o.wrap = false
o.showmode = false          -- the status line already shows the mode

o.expandtab = true          -- Tab inserts spaces
o.shiftwidth = 4
o.tabstop = 4

o.ignorecase = true         -- Case insensitive search 
o.smartcase = true 

o.splitright = true
o.splitbelow = true
o.undofile = true           -- undo still works after closing a file
o.clipboard = "unnamedplus" -- share the macOS clipboard

---------------------------------------------------------------- Plugins
local Plug = vim.fn["plug#"]
vim.call("plug#begin")
Plug("catppuccin/nvim", { ["as"] = "catppuccin" }) -- theme
Plug("nvim-lualine/lualine.nvim")                  -- status line
Plug("ibhagwan/fzf-lua")                           -- find files and text
Plug("lewis6991/gitsigns.nvim")                    -- git changes in the margin
Plug("folke/which-key.nvim")                       -- shows available shortcuts
Plug("stevearc/conform.nvim")                      -- formatting
Plug("folke/snacks.nvim")                          -- image previews
vim.call("plug#end")

-- Runs a plugin's setup, skipping it if it isn't installed yet
local function setup(name, opts)
  local ok, plugin = pcall(require, name)
  if ok then plugin.setup(opts or {}) end
end

-- Transparent, so kitty's background and opacity show through
setup("catppuccin", { flavour = "mocha", transparent_background = true })
pcall(vim.cmd.colorscheme, "catppuccin-mocha")

-- Rounded solid blocks, like the starship prompt
setup("lualine", {
  options = {
    component_separators = "",
    section_separators = { left = "\u{E0B4}", right = "\u{E0B6}" },
    globalstatus = true,
  },
})
setup("fzf-lua")
setup("gitsigns")
setup("which-key")
setup("conform", {
  formatters_by_ft = {
    c = { "clang-format" },
    python = { "ruff_organize_imports", "ruff_format" },
  },
})
setup("snacks", { image = { enabled = true } })

---------------------------------------------------------------- Shortcuts
local map = vim.keymap.set
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

map("n", "<leader>f", "<cmd>FzfLua files<cr>", { desc = "Find file" })
map("n", "<leader>/", "<cmd>FzfLua live_grep<cr>", { desc = "Search text in project" })
map("n", "<leader>b", "<cmd>FzfLua buffers<cr>", { desc = "Open files" })
map("n", "<leader>r", "<cmd>FzfLua oldfiles<cr>", { desc = "Recent files" })
map("n", "<leader>h", "<cmd>FzfLua helptags<cr>", { desc = "Search help" })
map({ "n", "x" }, "<leader>F", function()
  require("conform").format({ async = true })
end, { desc = "Format file or selection" })

-- Move between splits
map("n", "<C-h>", "<C-w>h", { desc = "Split left" })
map("n", "<C-j>", "<C-w>j", { desc = "Split down" })
map("n", "<C-k>", "<C-w>k", { desc = "Split up" })
map("n", "<C-l>", "<C-w>l", { desc = "Split right" })

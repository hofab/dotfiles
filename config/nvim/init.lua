-------------------------------------------------------------------------------
-- SETS
-------------------------------------------------------------------------------
vim.cmd("syntax on")

vim.cmd.colorscheme("fhof")

-- Convert tabs to spaces
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.cmd("filetype plugin indent on")
-- allow opening a buffer with unwritten changes
vim.opt.hidden = true
-- no swap files
vim.opt.swapfile = false
-- Search details
vim.opt.incsearch = true
vim.opt.hlsearch = true
-- Do no wrap searching
vim.opt.wrapscan = false
-- Set text wrapping at 132 columns
vim.opt.textwidth = 132
-- Indent to the tab position when  you cross over the 132 line limit.
vim.opt.smartindent = true
-- Leave a couple of lines at the top and bottom when scrolling
vim.opt.scrolloff = 6
-- Give context on where you are in the file
vim.opt.ruler = true
-- wrapping is a problem more often than not.
vim.opt.wrap = false
vim.opt.fileformat = "unix"
vim.opt.showcmd = true
-- show tabs (permanent) and spaces (typing)
vim.opt.list = true
vim.opt.listchars = { tab = ">-", trail = "-" }

-- set ignores case for searches
vim.opt.ignorecase = true
vim.opt.guicursor = ""
-- set ripgrep as vimgrep
vim.opt.grepprg = "rg --vimgrep"
-- set signcolumn to no so we don't see a grey line on the left
vim.opt.signcolumn = "no"

-------------------------------------------------------------------------------
-- MAPPING
-------------------------------------------------------------------------------
-- Make 'Q' not annoyingly enter into ex edit mode!
vim.keymap.set("n", "Q", "<nop>")
vim.keymap.set("n", "K", "<nop>")

-------------------------------------------------------------------------------
-- UNDO
-------------------------------------------------------------------------------
if vim.fn.has("persistent_undo") == 1 then
    vim.opt.undodir = vim.env.HOME .. "/.vim/undodir"
    vim.opt.undofile = true
    vim.opt.undolevels = 1000
    vim.opt.undoreload = 10000
end

-------------------------------------------------------------------------------
-- MOUSE
-------------------------------------------------------------------------------
-- Allow the mouse to be used for selecting
vim.opt.mouse = "a" -- Enable all mouse behaviour (the default).

-------------------------------------------------------------------------------
-- AUTO COMMANDS
-------------------------------------------------------------------------------
-- Remove trailing whitepsaces for each line on save.
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*",
    command = [[%s/\s\+$//e]],
})

-- make quickfix work
vim.api.nvim_create_autocmd("BufEnter", {
    pattern = "*",
    callback = function()
        if vim.bo.filetype ~= "help" then
            -- Silently ignore invalid buffers
            pcall(vim.cmd, "ProjectRootCD")
        end
    end,
})

vim.api.nvim_create_autocmd("OptionSet", {
  pattern = "diff",
  callback = function()
    if #vim.fn.getbufinfo({ bufmodified = 0 }) > 0 and vim.fn.bufname():match("//[23]") == nil
       and vim.fn.search("^<<<<<<<", "nw") > 0 then
      vim.opt.diffopt:remove("linematch:40")
    end
  end,
})

-------------------------------------------------------------------------------
-- PLUGINS
-------------------------------------------------------------------------------
local Plug = vim.fn["plug#"]

-- Plugins will be downloaded under the specified directory.
vim.call("plug#begin", "~/.config/nvim/plugged")
-- Neovim Tree shitter
Plug("kyazdani42/nvim-web-devicons")
Plug("nvim-treesitter/nvim-treesitter", { ["branch"] = "main", ["do"] = ":TSUpdate" })

-- vim-telescope
Plug("nvim-telescope/telescope.nvim")
Plug("nvim-telescope/telescope-fzf-native.nvim", {
    ["do"] = "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build",
})
Plug("SirVer/ultisnips")
Plug("honza/vim-snippets")
Plug("tpope/vim-fugitive")
Plug("numToStr/Comment.nvim")
Plug("tpope/vim-repeat")
Plug("kylechui/nvim-surround")

Plug("easymotion/vim-easymotion")
Plug("mbbill/undotree")
-- Plug("ktchen14/cscope-auto")
Plug("dbakker/vim-projectroot")
Plug("tommcdo/vim-exchange")

-- add print statement with stuff under cursor, couldn't make it work with normal vim mapping
Plug("meain/vim-printer")
Plug("vim-scripts/DoxygenToolkit.vim")

-- status bar
Plug("nvim-lualine/lualine.nvim")
Plug("arkav/lualine-lsp-progress")

-- vim-lua
-- Plug("nvim-lua/completion-nvim")
Plug("nvim-lua/popup.nvim")
Plug("nvim-lua/plenary.nvim")
Plug("folke/todo-comments.nvim")

-- nvim looks
Plug("onsails/lspkind-nvim")
Plug("glepnir/lspsaga.nvim")

-- nvim autocomplete
Plug("neovim/nvim-lspconfig")
Plug("hrsh7th/cmp-nvim-lsp")
Plug("hrsh7th/cmp-buffer")
Plug("hrsh7th/cmp-path")
Plug("hrsh7th/cmp-cmdline")
Plug("hrsh7th/nvim-cmp")
Plug("quangnguyen30192/cmp-nvim-ultisnips")

-- For vsnip users.
-- Plug("hrsh7th/cmp-vsnip")
-- Plug("hrsh7th/vim-vsnip")
-- Plug("one-harsh/vscode-cpp-snippets")

-- Alternative file explorer
Plug("mikavilpas/yazi.nvim")

-- auto-pairs that works with compe
Plug("windwp/nvim-autopairs")

-- show key mappings if lost
Plug("folke/which-key.nvim")

-- better quick fix
Plug("kevinhwang91/nvim-bqf")

-- Markdown Preview in Firefox
Plug("brianhuster/live-preview.nvim")

-- reload/restart functionality while running
Plug("famiu/nvim-reload")

-- black integration for python
Plug("python/black")

-- List ends here. Plugins become visible to Vim after this call.
vim.call("plug#end")

-- Select diff algorithm
vim.opt.diffopt:append("algorithm:patience")

-- load lua folder
require("fhof")

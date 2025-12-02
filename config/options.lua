-- Disable Node
vim.g.loaded_node_provider = 0

-- Disable Perl
vim.g.loaded_perl_provider = 0

-- Scrolling / Numbering
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.scrolloff = 8

-- Indenting
vim.opt.expandtab = true
vim.opt.shiftround = true
vim.opt.smartindent = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 0 -- 0 sets it to match tabstop

-- FS / History
vim.opt.backup = false
vim.opt.backupcopy = 'yes'
vim.opt.swapfile = false
vim.opt.undofile = true
---@diagnostic disable-next-line: assign-type-mismatch
vim.opt.undodir = os.getenv('HOME') .. '/.local/share/nvim/undodir'

-- Search
vim.opt.hlsearch = false
vim.opt.ignorecase = true
vim.opt.incsearch = true
vim.opt.smartcase = true
vim.opt.wrapscan = false

-- Timeouts
vim.opt.timeout = true
vim.opt.timeoutlen = 500

-- Completions
vim.opt.completeopt = 'fuzzy,menu,menuone,noinsert,noselect'
vim.opt.wildmode = 'longest:full,full'

-- Layout
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.cmdheight = 1

-- Language
vim.opt.spelllang = { 'en', 'en_ca' }

-- Look & Feel
vim.opt.termguicolors = true -- 24bit colours
vim.opt.background = 'dark'
vim.opt.list = true
vim.opt.cursorline = true

-- Disable Mouse
vim.opt.mouse = nil

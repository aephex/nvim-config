local map = vim.keymap.set

-- vim.g.mapleader set in init.lua

-- Buffers
map("n", "<C-PageUp>", vim.cmd.bprevious, { desc = 'Previous buffer' })
map("n", "<C-PageDown>", vim.cmd.bnext, { desc = 'Next buffer' })

-- Clipboard
map({ "n", "v" }, "<leader>y", [["+y]], { desc = 'Yank selection to system' })
map("n", "<leader>Y", [["+Y]], { desc = 'Yank line to system' })
map("x", "<leader>p", [["_dP]], { desc = 'keep clipboard when pasting' })
map({ "n", "v" }, "<leader>d", [["_d]], { desc = 'keep clipboard when deleting' })

-- Commands
map("n", "gX", "yiW:!google-chrome-stable <cfile><CR>", { desc = 'Open URL with Chrome' }) -- gx without <leader> will use default browser
map("n", "<leader>q", vim.cmd.bdelete, { desc = 'Close current buffer' })
map("n", "<leader>Q", ":bdelete!<CR>", { desc = 'Force close current buffer' })
map("n", "<leader>x", "<vim.cmd>!chmod +x %<CR>", { silent = true, desc = 'Make current file executable' })
map("n", "<F3>", vim.cmd.Ex, { desc = 'Open Explorer (NetRW)' })
map("n", "<leader>e", ":Ex %:p:h<CR>", { desc = 'open [e]xplorer in CWD' })
-- map('n', '<leader>cc', ':ColorizerToggle<CR>', { desc = '[c]olor [c]odes toggle' })

-- Codeium
-- map('n', '<leader>ae', ':Codeium Enable<CR>', { desc = '[a]i [e]nable' })
-- map('n', '<leader>ad', ':Codeium Disable<CR>', { desc = '[a]i [d]isable' })
-- map('i', '<M-a>', function() return vim.fn['codeium#Accept']() end, { desc = 'Accept Codeium Completion', expr = true })
-- map('i', '<M-x>', function() return vim.fn['codeium#Clear']() end, { desc = 'Clear Codeium Completion', expr = true })
-- Default: <M-[> Previous Completion
-- Default: <M-]> Next Completion

-- Moving
map("n", "<C-d>", "<C-d>zz", { desc = 'Half page down, keep view centered' })
map("n", "<C-u>", "<C-u>zz", { desc = 'Half page up, keep view centered' })
map("n", "n", "nzzzv", { desc = 'Next result, keep view centered' })
map("n", "N", "Nzzzv", { desc = 'Previous result, keep view centered' })

-- Move Selections
map("v", "J", ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })

-- Notes / KB / Wiki / Todo
-- All assume you are in the correct CWD.
-- Use Telescope/Projects keybinds below to ensure this
-- or set it with something like `:cd %:h` from an existing note.
-- It will replace everything except the first line and then try to format ('cause useless titles).
map('n', '<leader>gn', ":find index.md<CR><ESC>", { desc = '[g]o to [n]otes index' })
map('n', '<leader>nn', ":tabe .md | silent !mkdir -p %:p:h<C-b><C-Right><Right>", { desc = '[n]ew [n]ote' })
map('n', '<leader>ni',
  "gg\"zddVGdi<C-r>=map(glob('**/*', 0, 1), 'join([\"-\", v:val])')<CR><ESC>gg\"zP:lua vim.lsp.buf.format()<CR>",
  { desc = 'generate [n]otes [i]ndex inline' })

-- Quality of Life
map("i", "<C-c>", "<Esc>")
map("n", "Q", "<nop>") -- disable shift+q

-- Search & Replace
map("n", "<C-h>", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = 'Replace occurences of word' })
map("v", "<C-h>", [[y<ESC>:%s@\V<C-r>0@@gI<Left><Left><Left>]], { desc = 'Replace occurences selection' })

-- Sessions
--map('n', '<leader>sn', function() sessions.new() end, { desc = '[s]ession [n]ew' })
--map('n', '<leader>sl', function() sessions.list() end, { desc = '[s]ession [l]ist' })
--map('n', '<leader>su', function() sessions.update() end, { desc = '[s]ession [u]pdate' })

-- Fuzzy Picker
-- Relies on config/picker.lua
map('n', '<leader>fg', ':FzfLua git_status<CR>', { desc = '[f]uzzy [g]it' })
map('n', '<leader>fgc', ':FzfLua git_commits<CR>', { desc = '[f]uzzy [g]it [c]ommits' })
map('n', '<leader>fgd', ':FzfLua git_diff<CR>', { desc = '[f]uzzy [g]it [d]iff' })
map('n', '<leader>fb', ':FzfLua buffers<CR>', { desc = '[f]uzzy [b]uffers' })
map('n', '<leader>ff', ':FzfLua files<CR>', { desc = '[f]uzzy [f]iles' })
map('n', '<leader>fr', ':FzfLua registers<CR>', { desc = '[f]uzzy [r]egisters' })
map('n', '<leader>fm', ':FzfLua marks<CR>', { desc = '[f]uzzy [m]arks' })
map('n', '<leader>fs', ':FzfLua live_grep<CR> ', { desc = '[f]uzzy [s]earch (live grep)' })
map('n', '<leader>fss', ':FzfLua global<CR> ', { desc = '[f]uzzy [ss]search (global)' })
map('n', '<F1>', ':FzfLua helptags<CR>', { desc = '[F1] Fuzzy help' })
map('n', '<leader>fh', ':FzfLua command_history<CR>', { desc = '[f]uzzy [h]istory' })
map('n', '<leader>fw', ':FzfLua grep_cword<CR>', { desc = '[f]uzzy search for current [w]ord' })
map('n', '<leader>fk', ':FzfLua keymaps<CR>', { desc = '[f]uzzy [k]eymaps' })
map('n', '<leader>fpp', ':FzfLua keymaps<CR>', { desc = '[f]uzzy [pp]paste registers' })
--map('n', '<leader>sp', telescope.extensions.projects.projects, { desc = '[s]earch [p]rojects' })

-- Only active when LSP client is attached
-- Relies on config/lsp.lua and config/picker.lua
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    local default_options = { buffer = bufnr, remap = false }

    local function opts(options)
      if options == nil then return default_options end

      for option, default in pairs(default_options) do
        if options[option] == nil then
          options[option] = default
        end
      end

      return options
    end

    map("n", "gd", ':FzfLua lsp_definitions<CR>', opts({ desc = '[g]o to [d]efinition' }))
    map("n", "gt", vim.lsp.buf.type_definition, opts({ desc = '[g]o to [t]ype definition' }))
    map({ 'n', 'i' }, "<C-k>", vim.lsp.buf.signature_help, opts({ desc = 'Signature Help' }))
    map("n", "<leader>f", vim.lsp.buf.format, { desc = 'Format buffer using LSP' })
    map("n", "<leader>ca", vim.lsp.buf.code_action, opts({ desc = '[c]ode [a]ction' })) -- also <F4>
    map("n", "<leader>cd", vim.diagnostic.open_float, opts({ desc = '[c]ode [d]iagnostics (current line)' }))
    map("n", "<leader>fd", ':FzfLua diagnostics_document<CR>', opts({ desc = '[f]uzzy [d]iagnostics' }))
    map("n", "<leader>fdd", ':FzfLua diagnostics_workspace<CR>', opts({ desc = '[f]uzzy [dd]diagnostics in workspace' }))
    map("n", "<leader>ci", ':FzfLua lsp_implementations<CR>', opts({ desc = '[c]ode [i]mplementations' }))
    map("n", "<leader>cf", ':FzfLua lsp_finder<CR>', opts({ desc = '[c]ode [f]inder' }))
    map("n", "<leader>cr", ':FzfLua lsp_references<CR>', opts({ desc = '[c]ode [r]eferences' }))
    map("n", "<leader>cs", ':FzfLua lsp_document_symbols<CR>', opts({ desc = '[c]ode [s]ymbols' }))
    map("n", "<leader>css", ':FzfLua lsp_workspace_symbols<CR>', opts({ desc = '[c]ode [ss]symbols workpace' }))
  end,
})

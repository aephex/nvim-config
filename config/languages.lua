-----------------------------------------------------------------------------
------------------------------ || LSPCONFIG || ------------------------------

-- Adds default configs for LSPs automatically
-- Specific configuration overrides can be found in NVIMCONFIGDIR/lsp/LANGUAGE.lua
vim.pack.add {
  {
    src = 'https://github.com/neovim/nvim-lspconfig',
    version = vim.version.range('^2'),
  },
}

local lsps = {
  'bashls',
  'cfn-lsp-extra',
  'docker_compose_language_service',
  'gopls',
  'gitlab_ci_ls',
  'intelephense',
  'lua_ls',
  'pylsp',
  'yamlls',
  'jsonls',
}

-- Enable the above LSPs
for _, l in ipairs(lsps) do
  vim.lsp.enable(l)
end


-----------------------------------------------------------------------------
------------------------------ || TREESITTER || -----------------------------

-- Add (better) highlighting and language parsers using Treesitter
vim.pack.add({
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    version = vim.version.range('0.*'),
  }
})

require('nvim-treesitter.configs').setup {
  ensure_installed = {
    "go",
    "json",
    "lua",
    "markdown",
    "markdown_inline",
    "php",
    "query",
    "vim",
    "vimdoc",
    "yaml",
  },
  auto_install = true,
  highlight = {
    enable = true,
    disable = {},
    additional_vim_regex_highlighting = false,
  }
}

-----------------------------------------------------------------------------
------------------------------ || FILETYPES || ------------------------------

-- Recognize all possible docker compose filenames
vim.filetype.add({
  pattern = {
    ["compose.*%.ya?ml"] = "yaml.docker-compose",
    ["docker%-compose.*%.ya?ml"] = "yaml.docker-compose",
  },
})

-- Recognize GitLab CI files
vim.filetype.add({
  pattern = {
    ['%.gitlab%-ci%.ya?ml'] = 'yaml.gitlab'
  }
})

-- Recognize Cloudformation files by first two lines
vim.filetype.add({
  pattern = {
    ['.*'] = {
      priority = math.huge,
      function(path, bufnr)
        local lines = vim.api.nvim_buf_get_lines(bufnr, 0, 2, false)
        local line1 = lines[1] or ''
        local line2 = lines[2] or ''
        if string.match(line1, [[^AWSTemplateFormatVersion]]) or
            string.match(line1, [[AWS::Serverless-2016-10-31]]) then
          return 'yaml.cloudformation'
        elseif string.match(line1, [[["']AWSTemplateFormatVersion]]) or
            string.match(line2, [[["']AWSTemplateFormatVersion]]) or
            string.match(line1, [[AWS::Serverless-2016-10-31]]) or
            string.match(line2, [[AWS::Serverless-2016-10-31]]) then
          return 'json.cloudformation'
        end
      end,
    },
  },
})

if vim.fn.has('nvim-0.12') == 0 then
  error('Need Neovim 0.12+ in order to use this config')
end

local deps = {
  'curl',
  'fd',
  'fzf',
  'git',
  'rg',
  'xsel',
}

for _, cmd in ipairs(deps) do
  local name = type(cmd) == "string" and cmd or vim.inspect(cmd)
  local commands = type(cmd) == "string" and { cmd } or cmd
  ---@cast commands string[]
  local found = false

  for _, c in ipairs(commands) do
    if vim.fn.executable(c) == 1 then
      name = c
      found = true
    end
  end

  if not found then
    error(("`%s` is not installed"):format(name))
  end
end

-- set mapleader before any other configs
vim.g.mapleader = "\\"

-- add config directory to package.path
local config_path_config = vim.fn.stdpath("config") .. "/config"
package.path = config_path_config .. "/?.lua;" .. package.path

-- require all files in CONFIGDIR/config/*.lua
local files = vim.fn.readdir(config_path_config, [[v:val =~ '\.lua$']])

for _, f in ipairs(files) do
  -- skip init.lua and any files that start with underscores (disabled)
  if f ~= "init" and f:sub(1, 1) ~= "_" then
    local ok, err = pcall(require, f:gsub("%.lua$", ""))
    if not ok then
      error(("Error loading %s...\n\n%s"):format(f, err))
    end
  end
end

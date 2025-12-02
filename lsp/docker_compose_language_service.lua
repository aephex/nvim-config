return {
  telemetry = { telemetryLevel = 'off' },
  root_dir = function(bufnr, on_dir)
    on_dir(vim.fs.root(bufnr, { 'compose.yml', 'compose.yaml', 'docker-compose.yml', 'docker-compose.yaml' }))
  end,
}

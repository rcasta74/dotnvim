local lsp = require("config.lsp")

local servers = {
  --"lua_ls",
  --"rust_analyzer",
  "jdtls",
  "sonarqube",
}

for _, server in ipairs(servers) do
  vim.lsp.config(server, {
    flags = { debounce_text_changes = 2000 },
    -- on_attach = lsp.on_attach,
  })

  -- vim.lsp.log.set_level("trace")
  vim.lsp.enable(server)
end


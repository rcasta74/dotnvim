local jdtls_bin_dir = vim.fn.stdpath('data') .. '/lsp/jdtls/server/bin'
local jdtls_bundle_dir = vim.fn.stdpath('data') .. '/lsp/jdtls/bundles'
local jdtls_cache_dir = vim.fn.stdpath('cache') .. '/jdtls'

local bundles = {
    vim.fn.glob(jdtls_bundle_dir .. "/java-debug/com.microsoft.java.debug.plugin-*.jar", 1),
}

local java_test_bundles = vim.split(vim.fn.glob(jdtls_bundle_dir .. "/java-test/*.jar", 1), "\n")
local excluded = {
  "com.microsoft.java.test.runner-jar-with-dependencies.jar",
  "jacocoagent.jar",
}
for _, java_test_jar in ipairs(java_test_bundles) do
  local fname = vim.fn.fnamemodify(java_test_jar, ":t")
  if not vim.tbl_contains(excluded, fname) then
    table.insert(bundles, java_test_jar)
  end
end


return {
  ---@param dispatchers? vim.lsp.rpc.Dispatchers
  ---@param config vim.lsp.ClientConfig
  cmd = function(dispatchers, config)
    local markers = config.root_markers or {}
    local root_dir = config.root_dir or vim.fs.root(0,markers)

    local data_dir = jdtls_cache_dir
    if root_dir then
      data_dir = data_dir .. '/' .. vim.fn.fnamemodify(root_dir, ':p:h:t')
    end
  
    local config_cmd = {
      jdtls_bin_dir .. '/jdtls',
      '-data',
      data_dir .. "/workspace",
      '--configuration',
      data_dir .. "/config",
    }
  
    return vim.lsp.rpc.start(config_cmd, dispatchers, {
        cwd = config.cmd_cwd,
        env = config.cmd_env,
        detached = config.detached,
    })
  end,
  init_options = {
    bundles = bundles
  },
  on_attach = require("config.lsp").on_attach,
}

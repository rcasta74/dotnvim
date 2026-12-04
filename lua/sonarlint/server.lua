local M = {
  commands = {},
  filetypes = { "java" },
  handlers = {},
  root_files = { ".git", "pom.xml", },
  settings = {},
  init_options = {
    productKey = "sonarqube",
    productName = "sonarqube",
    architecture = vim.loop.os_uname().machine,
    firstSecretDetected = false,
    platform = vim.loop.os_uname().sysname,
    productVersion = "0.0.1",
    showVerboseLogs = true,
    workspaceName = vim.fn.getcwd(),
    automaticAnalysis = true,
    disableTelemetry = true,
  },
}

-- M.handlers["sonarlint/canShowMissingRequirementsNotification"] = function()
--     return false
-- end

M.handlers["sonarlint/isOpenInEditor"] = function()
  return true
end

-- M.handlers["sonarlint/shouldAnalyseFile"] = function()
--   return {
--     shouldBeAnalysed = true,
--   }
-- end
--
-- M.handlers["sonarlint/listFilesInFolder"] = function(_, params, _, _)
--   local folder = vim.uri_to_fname(params.folderUri)
--   local files = vim.fs.dir(folder)
--
--   local result = {
--     foundFiles = {},
--   }
--
--   for path, t in files do
--     if t == "file" then
--       table.insert(result.foundFiles, { fileName = path, filePath = folder })
--     end
--   end
--
--   return result
-- end
--
-- M.handlers["sonarlint/filterOutExcludedFiles"] = function(_, params, _, _)
--   return params
-- end
--
-- M.handlers["sonarlint/showRuleDescription"] = function(_, req, _, _)
--   local uri = "https://next.sonarqube.com/sonarqube/coding_rules?q=%s&open=%s"
--   vim.ui.open(string.format(uri, req.key, req.key))
-- end
--
-- M.handlers["sonarlint/needCompilationDatabase"] = function(_, _, ctx)
--   return nil
-- end
--

local java = require("sonarlint.java")

M.handlers["sonarlint/getJavaConfig"] = function(_, request, _, _)
    return java.get_java_config({await_jdtls = true}, request)
end

java.register_jdtls_callback()

return M

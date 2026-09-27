local sonarlint_base_path = vim.fn.stdpath('data') .. '/lsp/sonarlint-ls'

local command = {
    'java',
    '-jar',
    sonarlint_base_path .. '/server/sonarlint-ls.jar',
    '-stdio',
}

local analyzers = vim.list_extend(
    { '-analyzers' },
    vim.fn.glob(sonarlint_base_path .. '/analyzers/sonar*.jar', true, true)
)

if #analyzers > 1 then
    vim.list_extend(command, analyzers)
end

local server = require("sonarlint.server")

server.handlers["sonarlint/getTokenForServer"] = function()
  return "squ_a53d47d010247a1e2f03cafef958fbb5e33e6775"
  -- return vim.trim(vim.fn.readfile(vim.fn.expand("~/.config/nvim/sonarqube_token"))[1])
end

return {
  cmd = command,
  filetypes = { "java" },
  init_options = server.init_options,
  handlers = server.handlers,
  autostart = true,
  settings = {
    sonarlint = {
      connectedMode = {
        connections = {
          sonarqube = {
            { serverUrl = "http://127.0.0.1:9000" }
          },
        },
        project = { projectKey = "SonarTest" },
      },
    },
  },
}

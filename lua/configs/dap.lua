local dap = require "dap"

dap.configurations.c = {
  {
    name = "Launch",
    type = "codelldb",
    request = "launch",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
  },
}

dap.configurations.cpp = dap.configurations.c

dap.configurations.go = {
  {
    type = "go",
    name = "Debug (Delve)",
    request = "launch",
    program = "${file}",
  },
}

dap.configurations.java = {
  {
    type = "java",
    request = "launch",
    name = "Launch (Debug)",
    mainClass = function()
      return vim.fn.input "Main class: "
    end,
  },
  {
    type = "java",
    request = "attach",
    name = "Attach (Remote)",
    hostName = "127.0.0.1",
    port = 5005,
  },
}

dap.listeners.after.event_initialized["dapui_config"] = function()
  require("dapui").open()
end

dap.listeners.before.event_terminated["dapui_config"] = function()
  require("dapui").close()
end

dap.listeners.before.event_exited["dapui_config"] = function()
  require("dapui").close()
end

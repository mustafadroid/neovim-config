require "nvchad.mappings"

local map = vim.keymap.set

local function run_code()
  local ft = vim.bo.filetype
  local cmd = ({
    c = { "gcc", "%", "-o", "%:p:r", "&&", "%:p:r" },
    cpp = { "g++", "%", "-o", "%:p:r", "&&", "%:p:r" },
    go = { "go", "run", "%" },
    rust = { "cargo", "run" },
    java = { "java", "%:r" },
    python = { "python3", "%" },
    javascript = { "node", "%" },
    typescript = { "npx", "tsx", "%" },
    php = { "php", "%" },
    sh = { "bash", "%" },
    lua = { "lua", "%" },
  })[ft]

  if not cmd then
    vim.notify("No runner for filetype: " .. ft, vim.log.levels.WARN)
    return
  end

  local term = require "toggleterm.terminal"
  local Terminal = term.Terminal
  local terminal = Terminal:new {
    direction = "horizontal",
    size = 15,
    close_on_exit = true,
  }
  terminal:toggle()
  vim.schedule(function()
    terminal:send(cmd, true)
  end)
end

map("n", "<leader>r", run_code, { desc = "Run current file" })
map("n", "<leader>ni", function() require("configs.project_init").init_project() end, { desc = "Init new project" })
map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

local builtin = require "telescope.builtin"
map("n", "<C-p>", builtin.find_files, { desc = "Telescope find files" })
map("n", "<C-f>", builtin.live_grep, { desc = "Telescope live grep" })
map("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
map("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })

map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
map("n", "gr", builtin.lsp_references, { desc = "LSP references" })
map("n", "gI", vim.lsp.buf.implementation, { desc = "Go to implementation" })
map("n", "K", vim.lsp.buf.hover, { desc = "LSP hover" })
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "LSP rename" })
map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP code action" })

map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { desc = "Toggle breakpoint" })
map("n", "<leader>dB", function()
  require("dap").set_breakpoint(vim.fn.input "Breakpoint condition: ")
end, { desc = "Conditional breakpoint" })
map("n", "<leader>dc", function() require("dap").continue() end, { desc = "Continue / start debug" })
map("n", "<leader>dso", function() require("dap").step_over() end, { desc = "Step over" })
map("n", "<leader>dsi", function() require("dap").step_into() end, { desc = "Step into" })
map("n", "<leader>dsO", function() require("dap").step_out() end, { desc = "Step out" })
map("n", "<leader>dt", function() require("dap").terminate() end, { desc = "Terminate debug" })
map("n", "<leader>du", function() require("dapui").toggle() end, { desc = "Toggle DAP UI" })
map("n", "<leader>dr", function()
  require("dapui").eval(nil, { enter = true })
end, { desc = "Evaluate expression" })
map({ "n", "v" }, "<leader>dh", function() require("dapui").eval() end, { desc = "Hover evaluate" })

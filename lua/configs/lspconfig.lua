require("nvchad.configs.lspconfig").defaults()

local servers = {
  "clangd",
  "gopls",
  "jdtls",
  "rust_analyzer",
  "ts_ls",
  "intelephense",
  "pyright",
}
vim.lsp.enable(servers)

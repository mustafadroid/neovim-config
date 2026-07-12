return {
  {
    "stevearc/conform.nvim",
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "clangd",
        "gopls",
        "jdtls",
        "rust-analyzer",
        "typescript-language-server",
        "intelephense",
        "pyright",
      },
    },
  },

  {
    "mfussenegger/nvim-dap",
    config = function()
      require "configs.dap"
    end,
  },

  {
    "rcarriga/nvim-dap-ui",
    dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
    config = function()
      require "configs.dapui"
    end,
  },

  {
    "jay-babu/mason-nvim-dap.nvim",
    dependencies = { "mfussenegger/nvim-dap", "mason-org/mason.nvim" },
    opts = {
      handlers = {},
      ensure_installed = {
        "codelldb",
        "java-debug-adapter",
      },
    },
  },

  {
    "leoluz/nvim-dap-go",
    dependencies = { "mfussenegger/nvim-dap" },
    config = function()
      require("dap-go").setup()
    end,
  },

  {
    "ojroques/nvim-osc52",
    lazy = false,
    config = function()
      local osc52 = require "osc52"
      osc52.setup {
        max_length = 0,
        silent = false,
        trim = false,
      }

      vim.g.clipboard = {
        name = "OSC 52",
        copy = {
          ["+"] = function(text)
            osc52.copy(table.concat(text, "\n"))
          end,
          ["*"] = function(text)
            osc52.copy(table.concat(text, "\n"))
          end,
        },
        paste = {
          ["+"] = function()
            return { vim.fn.getreg "+", vim.fn.getregtype "+" }
          end,
          ["*"] = function()
            return { vim.fn.getreg "*", vim.fn.getregtype "*" }
          end,
        },
      }
    end,
  },
}

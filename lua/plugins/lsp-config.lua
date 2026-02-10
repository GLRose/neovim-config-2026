return {
  {
    "mason-org/mason.nvim",
    config = function()
      require("mason").setup()
    end
  },
  {
    "mason-org/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "ts_ls", "eslint" }
      })
    end
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      vim.lsp.enable("lua_ls")
      vim.lsp.enable("ts_ls")
      vim.lsp.enable("eslint")
    end,
  },

  vim.lsp.config("lua_ls", {
    capabilities = capabilities,
    settings = {
      Lua = {
        diagnostics = {
          globals = { "vim" },
        },
        workspace = {
          library = vim.api.nvim_get_runtime_file("", true),
          checkThirdParty = false,
        },
      },
    },
  }),

      {
        "neovim/nvim-lspconfig",
        dependencies = {
          "hrsh7th/cmp-nvim-lsp",
        },
        config = function()
          -- Get LSP capabilities from nvim-cmp
          local capabilities = require("cmp_nvim_lsp").default_capabilities()

          -- Configure servers with capabilities
          vim.lsp.config("lua_ls", { capabilities = capabilities })
          vim.lsp.config("ts_ls", { capabilities = capabilities })
          vim.lsp.config("eslint", { capabilities = capabilities })

          -- Enable servers
          vim.lsp.enable("lua_ls")
          vim.lsp.enable("ts_ls")
          vim.lsp.enable("eslint")

          -- Keybindings on LSP attach
          vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(args)
              local bufnr = args.buf
              local opts = { buffer = bufnr }

              vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
              vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
              vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
              vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
              vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
            end,
          })
        end,
      }
}

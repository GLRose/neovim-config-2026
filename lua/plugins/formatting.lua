return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_fallback = true })
        end,
        mode = "",
        desc = "Format buffer",
      },
    },
    opts = {
      formatters_by_ft = {
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
        html = { "prettier" },
        css = { "prettier" },
      },
      formatters = {
        prettier = {
          -- This ensures Windows finds the executable correctly 
          -- and handles your .prettierrc.json automatically
          condition = function(_, ctx)
            return vim.fs.find({ ".prettierrc", ".prettierrc.json", "prettier.config.js" }, { path = ctx.filename, upward = true })[1] ~= nil
          end,
        },
      },
      -- Optional: This makes format-on-save work automatically
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
    },
  },
}

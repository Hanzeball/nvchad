local options = {
  ft_parsers = {
    css = true,
  },

  formatters_by_ft = {
    lua = { "stylua" },
    markdown = { "prettierd", "prettier" },
    css = { "eslint_d", "prettierd", "prettier" },
    scss = { "eslint_d", "prettierd", "prettier" },
    html = { "eslint_d", "prettierd", "prettier" },
    ts = { "eslint_d", "prettierd", "prettier" },
    tsx = { "eslint_d", "prettierd", "prettier" },
    typescript = { "eslint_d", "prettierd", "prettier" },
    typescriptreact = { "eslint_d", "prettierd", "prettier" },
    javascript = { "eslint_d", "prettierd", "prettier" },
    javascriptreact = { "eslint_d", "prettierd", "prettier" },
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 3000,
    lsp_fallback = true,
  },
}

return options

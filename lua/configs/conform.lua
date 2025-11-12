local formatters = { "eslint_d", "prettierd", "prettier" }
local options = {
  ft_parsers = {
    css = true,
  },

  formatters_by_ft = {
    lua = { "stylua" },
    css = formatters,
    scss = formatters,
    html = formatters,
    ts = formatters,
    tsx = formatters,
    typescript = formatters,
    javascript = formatters,
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 3000,
    lsp_fallback = true,
    async = true,
  },
}

return options

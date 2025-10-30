return {
  {
    "mason-org/mason.nvim",
    opts = {
      -- keep default + add your registry (github/path/lua)
      registries = {
        "github:mason-org/mason-registry", -- default (keep)
        "github:Crashdummyy/mason-registry",
      },
      ensure_installed = {
        "lua-language-server",

        "xmlformatter",
        -- "csharpier",
        "prettier",
        "prettierd",
        "eslint_d",

        "stylua",
        "bicep-lsp",
        "html-lsp",
        "css-lsp",
        "eslint-lsp",
        "typescript-language-server",
        "json-lsp",
        "rust-analyzer",

        -- !
        "roslyn",
        "rzls",
        -- "csharp-language-server",
        -- "omnisharp",
      },
    },
  },
}

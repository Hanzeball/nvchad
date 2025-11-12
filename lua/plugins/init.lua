return {
  {
    "nvim-lua/plenary.nvim",
  },
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- uncomment for format on save
    opts = require "configs.conform",
    cmd = "ConformInfo", -- otherwise ConformInfo don't show up until first <leader>fm
    config = function()
      ---@diagnostic disable-next-line: different-requires
      local conform = require "conform"
      conform.setup(require "configs.conform")
      vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = "*",
        callback = function(args)
          conform.format { bufnr = args.buf }
        end,
      })
    end,
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    lazy = false,
    build = ":TSUpdate",
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "vimdoc",
        "html",
        "css",
        "c_sharp",
        "razor",
        "typescript",
      },
    },
  },

  {
    "tpope/vim-fugitive",
    cmd = { "Git", "Gblame" }, -- lazy-load on Git commands
  },

  {
    "seblyng/roslyn.nvim",
    ---@module 'roslyn.config'
    ---@type RoslynNvimConfig
    ft = { "cs", "razor" },
    opts = {
      choose_target = function(target)
        return (type(target) == "table" and target[1]) or nil
      end,
    },
    -- dependencies = {
    -- 	{
    -- 		-- By loading as a dependencies, we ensure that we are available to set
    -- 		-- the handlers for Roslyn.
    -- 		"tris203/rzls.nvim",
    -- 		config = true,
    -- 	},
    -- },
    -- lazy = false,
    -- config = function()
    -- 	-- Use one of the methods in the Integration section to compose the command.
    -- 	local mason_registry = require("mason-registry")
    --
    -- 	local rzls_path = vim.fn.expand("$MASON/packages/rzls/libexec")
    -- 	local cmd = {
    -- 		"roslyn",
    -- 		"--stdio",
    -- 		"--logLevel=Information",
    -- 		"--extensionLogDirectory=" .. vim.fs.dirname(vim.lsp.get_log_path()),
    -- 		"--razorSourceGenerator=" .. vim.fs.joinpath(rzls_path, "Microsoft.CodeAnalysis.Razor.Compiler.dll"),
    -- 		"--razorDesignTimePath="
    -- 			.. vim.fs.joinpath(rzls_path, "Targets", "Microsoft.NET.Sdk.Razor.DesignTime.targets"),
    -- 		"--extension",
    -- 		vim.fs.joinpath(rzls_path, "RazorExtension", "Microsoft.VisualStudioCode.RazorExtension.dll"),
    -- 	}
    --
    -- 	vim.lsp.config("roslyn", {
    -- 		cmd = cmd,
    -- 		handlers = require("rzls.roslyn_handlers"),
    -- 		settings = {
    -- 			["csharp|inlay_hints"] = {
    -- 				csharp_enable_inlay_hints_for_implicit_object_creation = true,
    -- 				csharp_enable_inlay_hints_for_implicit_variable_types = true,
    --
    -- 				csharp_enable_inlay_hints_for_lambda_parameter_types = true,
    -- 				csharp_enable_inlay_hints_for_types = true,
    -- 				dotnet_enable_inlay_hints_for_indexer_parameters = true,
    -- 				dotnet_enable_inlay_hints_for_literal_parameters = true,
    -- 				dotnet_enable_inlay_hints_for_object_creation_parameters = true,
    -- 				dotnet_enable_inlay_hints_for_other_parameters = true,
    -- 				dotnet_enable_inlay_hints_for_parameters = true,
    -- 				dotnet_suppress_inlay_hints_for_parameters_that_differ_only_by_suffix = true,
    -- 				dotnet_suppress_inlay_hints_for_parameters_that_match_argument_name = true,
    -- 				dotnet_suppress_inlay_hints_for_parameters_that_match_method_intent = true,
    -- 			},
    -- 			["csharp|code_lens"] = {
    -- 				dotnet_enable_references_code_lens = true,
    -- 			},
    -- 		},
    -- 	})
    -- 	vim.lsp.enable("roslyn")
    --   end,
    --   choose_target = function(target)
    --     return (type(target) == "table" and target[1]) or nil
    --   end,
    -- init = function()
    -- 	-- We add the Razor file types before the plugin loads.
    -- 	vim.filetype.add({
    -- 		extension = {
    -- 			razor = "razor",
    -- 			cshtml = "razor",
    -- 		},
    -- 	})
    -- end,
  },

  {
    -- Debug Framework
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
    },
    config = function()
      require "configs.nvim-dap"
    end,
    event = "VeryLazy",
  },
  { "nvim-neotest/nvim-nio" },
  {
    -- UI for debugging
    "rcarriga/nvim-dap-ui",
    dependencies = {
      "mfussenegger/nvim-dap",
    },
    config = function()
      require "configs.nvim-dap-ui"
    end,
  },
  {
    "nvim-neotest/neotest",
    requires = {
      {
        "Issafalcon/neotest-dotnet",
      },
    },
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "antoinemadec/FixCursorHold.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
  },
  {
    "Issafalcon/neotest-dotnet",
    lazy = false,
    dependencies = {
      "nvim-neotest/neotest",
    },
  },
  {
    "rachartier/tiny-code-action.nvim",
    dependencies = {
      { "nvim-lua/plenary.nvim" },

      -- optional picker via telescope
      { "nvim-telescope/telescope.nvim" },
      -- -- optional picker via fzf-lua
      -- {"ibhagwan/fzf-lua"},
      -- -- .. or via snacks
      -- {
      --   "folke/snacks.nvim",
      --   opts = {
      --     terminal = {},
      --   }
      -- }
    },
    event = "LspAttach",
    opts = {},
  },
  -- {
  --   "nvimdev/indentmini.nvim",
  --   config = function()
  --     require("indentmini").setup {
  --       char = "|",
  --     } -- use default config
  --   end,
  -- },
  --
  { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },

  -- Notification manager
  {
    "rcarriga/nvim-notify",
    config = function()
      vim.notify = require "notify"
    end,
  },
  {
    "windwp/nvim-ts-autotag",
  },
}

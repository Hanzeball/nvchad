return {

  {
    "github/copilot.vim",
    lazy = false,
    config = function()                   -- Mapping tab is already used in NvChad
      vim.g.copilot_no_tab_map = true;    -- Disable tab mapping
      vim.g.copilot_assume_mapped = true; -- Assume that the mapping is already done
    end
  },

  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      { "nvim-lua/plenary.nvim", branch = "master" },
    },
    -- build = "make tiktoken",
    opts = {
      temperatue =0.1,
      auto_insert_mode = true,
      {
        window = {
          layout = 'float',
          width = 80,   -- Fixed width in columns
          height = 20,  -- Fixed height in rows
          border = 'rounded', -- 'single', 'double', 'rounded', 'solid'
          title = '🤖 AI Assistant',
          zindex = 100, -- Ensure window stays on top
        },

        headers = {
          user = '👤 You',
          assistant = '🤖 Copilot',
          tool = '🔧 Tool',
        },

        separator = '━━',
        auto_fold = true, -- Automatically folds non-assistant messages
      }             -- See Configuration section for options
    },
    keys = {
      { "<leader>cc",  "<cmd>CopilotChatToggle<cr>", desc = "Toggle Copilot Chat" },
      { "<leader>cr",  "<cmd>CopilotChatReset<cr>",  desc = "Reset Copilot Chat" },
      { "<leader>csm", "<cmd>CopilotChatModels<cr>", desc = "Copilot Select Model" },
    },
  },
}

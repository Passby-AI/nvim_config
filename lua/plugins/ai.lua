return {
  -- Copilot：只负责认证，不开幽灵补全
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    config = function()
      require("copilot").setup({
        suggestion = { enabled = false },
        panel = { enabled = false },
      })
    end,
  },

  -- CodeCompanion：Copilot + Gemini
  {
    "olimorris/codecompanion.nvim",
    cmd = {
      "CodeCompanion",
      "CodeCompanionChat",
    },
    keys = {
      {
        "<leader>a",
        "<cmd>CodeCompanionChat Toggle<CR>",
        desc = "AI Chat Toggle",
      },
      {
        "<leader>ac",
        "<cmd>CodeCompanionChat adapter=copilot<CR>",
        desc = "AI Chat (Copilot)",
      },
      {
        "<leader>ag",
        "<cmd>CodeCompanionChat adapter=gemini<CR>",
        desc = "AI Chat (Gemini)",
      },
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "zbirenbaum/copilot.lua",
    },
    config = function()
      require("codecompanion").setup({
        strategies = {
          chat = {
            adapter = "copilot",
          },
          inline = {
            enabled = false,
          },
        },

        adapters = {
          gemini = function()
            return require("codecompanion.adapters").extend("gemini", {
              env = {
                api_key = vim.env.GEMINI_API_KEY,
              },
            })
          end,
        },

        display = {
          chat = {
            window = {
              layout = "vertical",
              width = 0.35,
            },
          },
        },
      })
    end,
  },
}
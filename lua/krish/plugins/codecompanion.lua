return {
  "olimorris/codecompanion.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "zbirenbaum/copilot.lua", -- Dependency ensures authentication state is shared
  },
  config = function()
    require("codecompanion").setup({
      opts = {
        log_level = "ERROR", -- Logs complete HTTP headers and payloads
      },
      display = {
        chat = {
          window = {
            layout = "vertical", -- Options: "vertical", "horizontal", "float"
            width = 0.25, -- Sets split width to 25% (1/4th) of screen
            position = "right", -- Keeps window on the right side
          },
          show_settings = true, -- Shows adapter & model details in the header block
          show_token_count = true, -- Displays token usage metrics in the header
        },
      },
      strategies = {
        chat = {
          adapter = "copilot",
        },
        inline = {
          adapter = "copilot",
        },
        agent = {
          adapter = "copilot",
        },
      },
      adapters = {
        http = {
          copilot = function()
            return require("codecompanion.adapters").extend("copilot", {
              schema = {
                model = {
                  default = "auto", -- Tailored for GitHub Student Developer Plan
                },
              },
              opts = {
                stream = false, -- Disables streaming to prevent rendering locks
              },
            })
          end,
        },
      },
    })

    local map = vim.keymap.set

    -- 1. Toggle Chat Window (Normal & Visual)
    map({ "n", "v" }, "<leader>cp", "<cmd>CodeCompanionChat Toggle<cr>", {
      desc = "Toggle CodeCompanion Chat",
      silent = true,
    })

    -- 2. Inline Assistant (Normal Mode: Global Buffer / Visual Mode: Selected Lines)
    map("n", "<leader>ci", "<cmd>CodeCompanion<cr>", {
      desc = "CodeCompanion Inline Assistant (Buffer)",
      silent = true,
    })
    map("v", "<leader>ci", ":<C-u>'<,'>CodeCompanion<cr>", {
      desc = "CodeCompanion Inline Assistant (Selection)",
      silent = true,
    })

    -- 3. Action Palette
    map("n", "<leader>ca", "<cmd>CodeCompanionActions<cr>", {
      desc = "CodeCompanion Action Palette",
      silent = true,
    })
    map("v", "<leader>ca", ":<C-u>'<,'>CodeCompanionActions<cr>", {
      desc = "CodeCompanion Action Palette (Selection)",
      silent = true,
    })

    -- 4. Add Visual Selection to Active Chat Window
    map("v", "<leader>cq", ":<C-u>'<,'>CodeCompanionChat Add<cr>", {
      desc = "Add Selection to CodeCompanion Chat",
      silent = true,
    })
  end,
}

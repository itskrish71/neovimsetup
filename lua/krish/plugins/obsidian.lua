return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  lazy = true,
  ft = "markdown",
  -- Also load if you invoke any of these commands before opening a markdown file
  cmd = {
    "Obsidian",
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  opts = {
    legacy_commands = false,
    -- Disable legacy command names if you want clean :Obsidian <subcommand> syntax
    workspaces = {
      {
        name = "main",
        path = "~/Documents/Obsidian/Obsidian", -- Replace with your actual vault path
      },
    },
    frontmatter = {
      enabled = false,
    },

    daily_notes = {
      folder = "dailies", -- Adjust to match your vault's daily notes folder
      date_format = "%Y-%m-%d",
      alias_format = "%A, %B %d, %Y",
      default_tags = { "daily", "journal" },
      template = "Daily.md",
    },
    templates = {
      folder = "template",
      date_format = "%Y-%m-%d",
      time_format = "%H:%M",
      substitutions = {
        -- Makes {{date:dddd, MMMM DD, YYYY}} work in Neovim too
        ["date:dddd, MMMM DD, YYYY"] = function()
          return os.date("%A, %B %d, %Y")
        end,
      },
    },

    completion = {
      nvim_cmp = true, -- Set to false if you use blink.cmp or another engine
      min_chars = 2,
    },

    -- Follow URLs and internal links cleanly
    follow_url_func = function(url)
      vim.fn.jobstart({ "open", url }) -- macOS opener
    end,

    ui = {
      enable = true, -- Renders checkboxes, bullets, and callouts nicely in-buffer
    },
  },
  keys = {
    { "<leader>od", "<cmd>Obsidian today<cr>", desc = "Obsidian: Today's daily note" },
    { "<leader>oc", "<cmd>Obsidian toggle_checkbox<cr>", desc = "Obsidian: Toggle checkbox" },
    { "<leader>oo", "<cmd>Obsidian open<cr>", desc = "Obsidian: Open in app" },
    { "<leader>os", "<cmd>Obsidian search<cr>", desc = "Obsidian: Search vault" },
    { "<leader>oq", "<cmd>Obsidian quick_switch<cr>", desc = "Obsidian: Quick switch note" },
    { "<leader>ob", "<cmd>Obsidian backlinks<cr>", desc = "Obsidian: Backlinks" },
    { "<leader>on", "<cmd>Obsidian new<cr>", desc = "Obsidian: New note" },
    { "<leader>ot", "<cmd>Obsidian template<cr>", desc = "Obsidian: Insert template" },
  },
}

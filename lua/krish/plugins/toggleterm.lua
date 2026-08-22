return {
  {
    "akinsho/toggleterm.nvim",
    cmd = "ToggleTerm",
    build = ":ToggleTerm",
    -- 1. The Trigger Fix: Define ALL lazy-load triggers here
    keys = {
      { "<leader>tl", "<cmd>ToggleTerm<cr>", desc = "Toggle floating terminal" },
      { "<leader>ag", "<cmd>ToggleAntigravity<CR>", desc = "Toggle Antigravity CLI" },
    },
    opts = {
      open_mapping = [[<c-t>]],
      direction = "vertical",
      auto_scroll = false,
      -- 2. The Size Fix: Dynamically calculate 1/4th of the screen
      size = function(term)
        if term.direction == "horizontal" then
          return math.floor(vim.o.lines * 0.25)
        elseif term.direction == "vertical" then
          return math.floor(vim.o.columns * 0.25)
        end
      end,
      shade_filetypes = {},
      hide_numbers = true,
      insert_mappings = true,
      terminal_mappings = true,
      start_in_insert = true,
      close_on_exit = true,
    },
    config = function(_, opts)
      require("toggleterm").setup(opts)

      local Terminal = require("toggleterm.terminal").Terminal
      local antigravity = Terminal:new({
        cmd = "agy",
        direction = "vertical",
        hidden = true,
        auto_scroll = false,
        -- 3. The Keymap Isolation Fix: Map local buffer overrides
        on_open = function(term)
          vim.cmd("startinsert!")
          local bufopts = { noremap = true, silent = true, buffer = term.bufnr }

          -- Map 'jk' to exit insert mode specifically in this terminal
          vim.keymap.set("t", "jk", [[<C-\><C-n>]], bufopts)
          -- Map 'q' in normal mode to close this specific terminal
          vim.keymap.set("n", "q", "<cmd>close<CR>", bufopts)

          vim.keymap.set("t", "<ScrollWheelUp>", [[<C-\><C-n><C-y>]], bufopts)
        end,
      })

      -- Create the command that the `keys` table calls
      vim.api.nvim_create_user_command("ToggleAntigravity", function()
        antigravity:toggle()
      end, {})
    end,
  },
}

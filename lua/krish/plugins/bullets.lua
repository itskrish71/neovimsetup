return {
  "bullets-vim/bullets.vim",
  ft = { "markdown", "text", "gitcommit" },
  init = function()
    -- Enable in Markdown, text, and gitcommit buffers
    vim.g.bullets_enabled_file_types = { "markdown", "text", "gitcommit" }
    -- Don't create a new bullet if you press Enter on an empty bullet line
    vim.g.bullets_delete_last_bullet_if_empty = 1
    -- Keep checkboxes working cleanly with obsidian.nvim (<leader>oc)
    vim.g.bullets_checkbox_markers = " .oOX"
  end,
}

return {
  "folke/noice.nvim",
  event = "VeryLazy",
  opts = {
    cmdline = {
      enabled = true,
      view = "cmdline_popup", -- Floating command line in screen center
    },
    popupmenu = {
      enabled = true, -- Integrates with nvim-cmp
    },
  },
  dependencies = {
    "MunifTanjim/nui.nvim",
  },
}

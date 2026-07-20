-- return {
--   {
--     "CopilotC-Nvim/CopilotChat.nvim",
--     dependencies = {
--       { "nvim-lua/plenary.nvim", branch = "master" },
--     },
--     build = "make tiktoken",
--     opts = {
--       -- See Configuration section for options
--     },
--   },
-- }

return {
  "CopilotC-Nvim/CopilotChat.nvim",
  dependencies = {
    { "github/copilot.vim" },
    { "nvim-lua/plenary.nvim" },
  },
  opts = {
    -- 1. Hardcode the exact backend identifier for the model you want
    model = "gpt-5-mini",
  },
  config = function(_, opts)
    local chat = require("CopilotChat")

    -- 2. Force append the model into the Copilot system array to override the auto-block error
    local copilot_provider = require("CopilotChat.config.providers").copilot
    if copilot_provider and copilot_provider.get_models then
      local original_get_models = copilot_provider.get_models
      copilot_provider.get_models = function()
        local models = original_get_models() or {}
        table.insert(models, { id = "gpt-5-mini", name = "GPT-5 mini" })
        table.insert(models, { id = "gpt-5.2-mini", name = "GPT-5.2 mini" })
        return models
      end
    end

    -- 3. Initialize the plugin with your new explicit settings
    chat.setup(opts)
  end,
}

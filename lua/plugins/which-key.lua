return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 300
  end,
  opts = {},
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)

    local which_key_enabled = true
    vim.api.nvim_create_user_command("WhichKeyToggle", function()
      which_key_enabled = not which_key_enabled
      if which_key_enabled then
        wk.enable()
        vim.notify("WhichKey enabled")
      else
        wk.disable()
        vim.notify("WhichKey disabled")
      end
    end, { desc = "Toggle WhichKey popup" })
  end,
}

-- lua/plugins/blink.lua
-- blink.cmp: Fast, canonical completion engine
--   - Tab: show/cycle next suggestion (or jump snippet placeholder)
--   - Shift-Tab: cycle previous suggestion
--   - Enter: confirm selection
--   - C-j/C-k: alternate up/down navigation
--   - C-d/C-u: scroll documentation
return {
  "saghen/blink.cmp",
  event = "InsertEnter",
  version = "1.*",
  dependencies = {
    "rafamadriz/friendly-snippets",
    -- LuaSnip as the snippet engine so blink uses our custom snippets
    {
      "L3MON4D3/LuaSnip",
      version = "v2.*",
      build = "make install_jsregexp",
      config = function()
        require("luasnip").setup({})
        -- Load friendly-snippets
        require("luasnip.loaders.from_vscode").lazy_load()
        -- Load custom snippets from lua/snippets/
        require("luasnip.loaders.from_lua").lazy_load({
          paths = vim.fn.stdpath("config") .. "/lua/snippets",
        })
      end,
    },
  },

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    -- 'super-tab' preset: Tab shows/cycles completions and jumps snippet placeholders
    keymap = {
      preset = "super-tab",
      ["<C-j>"] = { "select_next", "fallback" },
      ["<C-k>"] = { "select_prev", "fallback" },
      ["<C-d>"] = { "scroll_documentation_down", "fallback" },
      ["<C-u>"] = { "scroll_documentation_up", "fallback" },
    },

    appearance = {
      nerd_font_variant = "mono",
    },

    completion = {
      -- Show documentation popup automatically
      documentation = { auto_show = true },
      -- Don't auto-select first item — Tab/Enter confirms explicitly
      list = { selection = { preselect = false, auto_insert = true } },
      -- Ghost text shows inline preview of the highlighted item
      ghost_text = { enabled = true },
    },

    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },

    -- Use LuaSnip as the snippet engine so blink picks up custom snippets
    snippets = { preset = "luasnip" },

    fuzzy = { implementation = "prefer_rust_with_warning" },
  },

  opts_extend = { "sources.default" },
}

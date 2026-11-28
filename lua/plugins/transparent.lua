return {
  -- Installs an explicit plugin engine to strip all Neovim backgrounds
  {
    "xiyaowong/transparent.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("transparent").setup({
        extra_groups = {
          "NormalFloat", "NeoTreeNormal", "NeoTreeNormalNC",
          "TelescopeNormal", "TelescopeBorder", "LazyNormal",
          "StatusLine", "StatusLineNC",
          "lualine_a_normal", "lualine_b_normal", "lualine_c_normal",
          "lualine_a_insert", "lualine_b_insert", "lualine_c_insert",
          "lualine_a_visual", "lualine_b_visual", "lualine_c_visual",
          "lualine_a_replace", "lualine_b_replace", "lualine_c_replace",
          "lualine_a_command", "lualine_b_command", "lualine_c_command",
          "lualine_a_inactive", "lualine_b_inactive", "lualine_c_inactive",
        }
      })
    end,
  },
}

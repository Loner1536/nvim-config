return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl",
  event = { "BufReadPost", "BufNewFile" },
  opts = function()
    vim.api.nvim_set_hl(0, "IblIndent", { fg = "#807C37" }) -- oasis dune khaki 900
    vim.api.nvim_set_hl(0, "IblScope", { fg = "#F0E68C" }) -- oasis dune khaki 500

    return {
      indent = {
        char = "│",
        highlight = "IblIndent",
      },
      scope = {
        char = "│",
        highlight = "IblScope",
        show_start = false,
        show_end = false,
      },
      exclude = {
        filetypes = { "help", "lazy", "mason", "neo-tree", "Trouble", "snacks_dashboard" },
      },
    }
  end,
}

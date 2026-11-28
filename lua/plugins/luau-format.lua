return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        luau = { "stylua" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        javascript = { "prettier" },
      },
      formatters = {
        stylua = {
          cwd = require("conform.util").root_file({
            ".stylua.toml",
            "stylua.toml",
            ".config.luau",
          }),
        },
      },
    },
  },
}

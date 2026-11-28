-- Prevent mason-lspconfig from auto-enabling luau_lsp — conflicts with the plugin
vim.lsp.config("*", {
  capabilities = {
    workspace = {
      didChangeWatchedFiles = {
        dynamicRegistration = true,
      },
    },
  },
})

return {
  {
    "lopi-py/luau-lsp.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    ft = { "luau" },
    opts = {
      platform = { type = "roblox" },
      sourcemap = {
        enabled = true,
        autogenerate = false,
        sourcemap_file = "sourcemap.json",
      },
      types = {
        roblox_security_level = "PluginSecurity",
      },
      fflags = {
        sync = true,
        enable_new_solver = true,
      },
    },
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      automatic_enable = {
        exclude = { "luau_lsp" },
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        luau_lsp = { enabled = false },
      },
    },
  },
}

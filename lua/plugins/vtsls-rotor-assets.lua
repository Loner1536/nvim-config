-- rotor $asset("...") live path completion — tsserver plugin shipped by
-- github.com/Loner1536/rotor-asset-plugin (private; cloned via ssh).
return {
    {
        "Loner1536/rotor-asset-plugin",
        url = "git@github.com:Loner1536/rotor-asset-plugin.git",
        lazy = true,
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = { "rotor-asset-plugin" },
        opts = function(_, opts)
            opts.servers = opts.servers or {}
            opts.servers.vtsls = vim.tbl_deep_extend("force", opts.servers.vtsls or {}, {
                settings = {
                    vtsls = {
                        -- Keep the Rotor plugin installed, but don't inject it into
                        -- tsserver while isolating the document-highlight crash.
                        tsserver = {
                            globalPlugins = {},
                        },
                    },
                    typescript = {
                        suggest = { classMemberSnippets = { enabled = false } },
                    },
                    javascript = {
                        suggest = { classMemberSnippets = { enabled = false } },
                    },
                },
            })
        end,
    },
}

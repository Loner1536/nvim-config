-- ts unused-var/import/param codes report as Error category from tsserver;
-- downgrade them to Warning since they never break the build.
local unused_codes = { [6133] = true, [6138] = true, [6192] = true, [6196] = true, [6198] = true, [6199] = true }

local orig_publish = vim.lsp.handlers["textDocument/publishDiagnostics"]
vim.lsp.handlers["textDocument/publishDiagnostics"] = function(err, result, ctx, config)
  if result and result.diagnostics then
    for _, d in ipairs(result.diagnostics) do
      if unused_codes[d.code] then
        d.severity = vim.diagnostic.severity.WARN
      end
    end
  end
  orig_publish(err, result, ctx, config)
end

return {
  "neovim/nvim-lspconfig",
  opts = {
    diagnostics = {
      virtual_text = false,
    },
    inlay_hints = {
      enabled = false,
    },
  },
}

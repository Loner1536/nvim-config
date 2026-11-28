return {
  "vyfor/cord.nvim",
  event = "VeryLazy",
  opts = function()
    local async = require("cord.core.async")
    local process = require("cord.core.uv.process")

    -- Check if a repo URL is public by trying to fetch its GitHub API entry.
    -- Returns the url if public, nil if private or not a GitHub repo.
    local function public_repo_url(opts)
      local url = opts.repo_url
      if not url then return nil end
      -- extract owner/repo from https://github.com/owner/repo(.git)
      local owner, repo = url:match("github%.com[:/]([^/]+)/([^/%.]+)")
      if not owner or not repo then return url end -- non-GitHub, show as-is
      return opts.cache:get_or_compute("repo_public:" .. owner .. "/" .. repo, 300, function()
        local result, err = process.spawn({
          cmd = "curl",
          args = { "-sf", "-o", "/dev/null", "-w", "%{http_code}",
                   "https://api.github.com/repos/" .. owner .. "/" .. repo },
        }):await()
        if err or result.code ~= 0 then return nil end
        local code = vim.trim(result.stdout)
        -- 200 = public, 404 = private/not found
        return code == "200" and url or nil
      end)
    end

    return {
      variables = true,
      editor = {
        client = "neovim",
        tooltip = "Neovim",
      },
      display = {
        theme = "default",
        flavor = "dark",
        swap_icons = false,
      },
      timestamp = {
        enabled = true,
        reset_on_change = true,
      },
      idle = {
        enabled = true,
        timeout = 300000,
        details = "Away from keyboard",
        tooltip = "💤",
      },
      text = {
        -- show "In workspace/subfolder" when the file isn't directly in the repo root
        workspace = function(opts)
          local file = vim.fn.expand("%:p")
          local root = vim.fs.root(file, { "rokit.toml", ".config.luau", ".git" })
            or vim.fn.getcwd()
          local dir = vim.fn.fnamemodify(file, ":h")
          local rel = dir:gsub(vim.pesc(root), ""):gsub("^/", "")
          local workspace = vim.fn.fnamemodify(root, ":t")
          if rel ~= "" then
            return workspace .. "/" .. rel
          end
          return workspace
        end,
        viewing      = "Viewing ${filename}",
        editing      = "Editing ${filename}",
        file_browser = "Browsing files",
        plugin_manager = "Managing plugins",
        vcs          = "Committing in ${workspace}",
        terminal     = "In terminal",
        dashboard    = "Dashboard",
      },
      buttons = {
        {
          label = "View Repository",
          url = async.wrap(function(opts)
            return public_repo_url(opts)
          end),
        },
        {
          label = "GitHub",
          url = "https://github.com/Loner1536",
        },
      },
      assets = {
        ["ts"]   = { tooltip = "TypeScript" },
        ["tsx"]  = { tooltip = "TypeScript" },
        ["lua"]  = { tooltip = "Lua" },
        ["luau"] = { tooltip = "Luau" },
        ["rs"]   = { tooltip = "Rust" },
      },
    }
  end,
}

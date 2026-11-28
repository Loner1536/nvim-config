-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Rojo sourcemap: automatically run `rojo sourcemap --watch` from the nearest
-- *.project.json when opening a Luau file. One job per project directory.
local rojo_jobs = {}

local function find_project_dir(file)
    local dir = vim.fn.fnamemodify(file, ":h")
    while dir ~= "/" do
        local matches = vim.tbl_filter(function(m)
            return not m:match("node_modules")
        end, vim.fn.glob(dir .. "/*.project.json", false, true))
        if #matches > 0 then return dir, vim.fn.fnamemodify(matches[1], ":t") end
        dir = vim.fn.fnamemodify(dir, ":h")
    end
    return nil, nil
end

local function start_rojo(project_dir, project_file)
    if rojo_jobs[project_dir] then return end
    -- Write sourcemap next to the project file so luau-lsp can be pointed at it.
    local job = vim.fn.jobstart({
        vim.fn.expand("~/.rokit/bin/rojo"),
        "sourcemap", "--watch", "--include-non-scripts",
        "--output", project_dir .. "/sourcemap.json",
        project_file,
    }, {
        cwd = project_dir,
        on_exit = function() rojo_jobs[project_dir] = nil end,
    })
    if job > 0 then rojo_jobs[project_dir] = job end
end

-- On startup, start rojo for every *.project.json found under cwd (skip node_modules).
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        local all = vim.fn.glob(vim.fn.getcwd() .. "/**/*.project.json", false, true)
        local seen = {}
        for _, match in ipairs(all) do
            if not match:match("node_modules") then
                local dir = vim.fn.fnamemodify(match, ":h")
                local file = vim.fn.fnamemodify(match, ":t")
                if not seen[dir] then
                    seen[dir] = true
                    start_rojo(dir, file)
                end
            end
        end
    end,
})

-- Also trigger when switching into a new buffer in case cwd changed.
vim.api.nvim_create_autocmd("BufEnter", {
    pattern = { "*.lua", "*.luau" },
    callback = function()
        local file = vim.fn.expand("%:p")
        local project_dir, project_file = find_project_dir(file)
        if project_dir and project_file then
            start_rojo(project_dir, project_file)
        end
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "luau", "typescript", "typescriptreact" },
    callback = function()
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.softtabstop = 4
        vim.opt_local.expandtab = true
    end,
})

-- JSX: pressing <CR> between `>` and `</` expands the tag onto three lines
-- with the cursor indented on the middle one.
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "typescriptreact", "javascriptreact" },
    callback = function(ev)
        vim.keymap.set("i", "<CR>", function()
            local line = vim.api.nvim_get_current_line()
            local col = vim.api.nvim_win_get_cursor(0)[2]
            if line:sub(col, col) == ">" and line:sub(col + 1, col + 2) == "</" then
                return "<CR><Esc>O"
            end
            -- cursor still inside the opening tag, e.g. `<frame|></frame>`:
            -- split so `>` gets its own line and props go on the middle one
            --   <frame
            --       |
            --   ></frame>
            if line:sub(col + 1, col + 3) == "></" then
                local keys = "<CR><Esc>O"
                if line:sub(col, col) == " " then keys = "<BS>" .. keys end
                return keys
            end
            -- self-closing tag, e.g. `<frame /|>` or `<frame|/>`:
            -- split so `/>` gets its own line and props go on the middle one
            --   <frame
            --       |
            --   />
            local rest = line:sub(col + 1)
            if rest:match("^ ?/>") then
                local keys = "<CR><Esc>O"
                if rest:sub(1, 1) == " " then keys = "<Del>" .. keys end
                return keys
            end
            local ok, mini_pairs = pcall(require, "mini.pairs")
            return ok and mini_pairs.cr() or "<CR>"
        end, { buffer = ev.buf, expr = true, replace_keycodes = true })
    end,
})

vim.api.nvim_create_autocmd("VimLeavePre", {
    callback = function()
        for _, job in pairs(rojo_jobs) do
            pcall(vim.fn.jobstop, job)
        end
    end,
})

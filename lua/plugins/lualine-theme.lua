local colors = {
  fg = "#ebdbb2",
  gray = "#a89984",
  orange = "#fe8019",
  green = "#b8bb26",
  yellow = "#fabd2f",
  red = "#fb4934",
  blue = "#83a598",
}

local function section(fg)
  return { bg = "none", fg = fg }
end

local transparent_gruvbox = {
  normal = {
    a = section(colors.orange),
    b = section(colors.fg),
    c = section(colors.gray),
  },
  insert = { a = section(colors.green), b = section(colors.fg), c = section(colors.gray) },
  visual = { a = section(colors.yellow), b = section(colors.fg), c = section(colors.gray) },
  replace = { a = section(colors.red), b = section(colors.fg), c = section(colors.gray) },
  command = { a = section(colors.blue), b = section(colors.fg), c = section(colors.gray) },
  inactive = { a = section(colors.gray), b = section(colors.gray), c = section(colors.gray) },
}

return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  opts = function(_, opts)
    opts.options = opts.options or {}
    opts.options.theme = transparent_gruvbox
  end,
}

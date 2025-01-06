-- Theme related colors: Material Darker
local colors = {
  black = "#000000",
  red = "#ff5370",
  green = "#c3e88d",
  yellow = "#ffcb6b",
  blue = "#82aaff",
  purple = "#c792ea",
  cyan = "#89ddff",
  white = "#ffffff",
  brightBlack = "#545454",
  background = "#212121",
  foreground = "#eeffff",
  selectionBackground = "#eeffff",
  cursorColor = "#ffffff",
}
-- Setting up the theme
local material_darker = {
  normal = {
    -- Foreground is the color of the text in this case
    a = { bg = colors.background, fg = colors.blue, gui = "bold" },
    b = { bg = colors.background, fg = colors.white },
    c = { bg = colors.background },
    x = { bg = colors.background },
    y = { bg = colors.background },
    z = { bg = colors.background, fg = colors.red },
  },
  insert = {
    a = { fg = colors.green, gui = "bold" },
    z = { bg = colors.background, fg = colors.red },
  },
  visual = {
    a = { fg = colors.yellow, gui = "bold" },
    z = { bg = colors.background, fg = colors.red },
  },
  replace = {
    a = { fg = colors.red, gui = "bold" },
    z = { bg = colors.background, fg = colors.red },
  },
  command = {
    a = { fg = colors.purple, gui = "bold" },
    z = { bg = colors.background, fg = colors.red },
  },
  inactive = {
    a = { bg = colors.background, fg = colors.brightBlack },
    b = { bg = colors.background, fg = colors.brightBlack },
  },
}

-- Setting up customs sections with icons from mini.icons
local icons = require("mini.icons")

-- Custom location in file. Format: Ln #, Col #
local function location()
  local line = vim.fn.line(".")
  local column = vim.fn.col(".")
  return string.format("Ln %d, Col %d", line, column)
end

-- Display LSP clients
local function lsp()
  -- Get LSP clients for current buffer
  local clients = vim.lsp.get_clients({ bufnr = vim.api.nvim_get_current_buf() })
  if next(clients) == nil then
    return "" -- No LSP clients are active
  end
  -- Show all the currents LSP's:
  -- local names = {}
  -- for _, client in pairs(clients) do
  --  table.insert(names, client.name)
  -- end
  -- return table.concat(names, ", ")
  return clients[1].name
end

local function folder()
  -- Get current folder path
  local cwd = vim.fn.getcwd()
  -- Trim so it only shows the folder name
  return cwd:match("([^/]+)$")
end

return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    opts.options = {
      theme = material_darker,
      component_separators = { left = "", right = "" },
      section_separators = { left = "", right = "" },
      disabled_filetypes = { statusline = { "dashboard", "lazy", "alpha", "snacks_dashboard" } },
    }
    opts.sections = {
      lualine_a = {
        { "mode", icon = icons.get("filetype", "vim"), padding = { left = 1, right = 1 } },
      },
      lualine_b = {
        { "filetype", icon_only = true, colored = true, padding = { left = 1, right = 0 } },
        { "filename", padding = { left = 0, right = 1 } },
      },
      lualine_c = {
        { "branch", icon = icons.get("filetype", "git"), padding = { left = 1, right = 1 } },
        {
          "diagnostics",
          update_in_insert = true,
          diagnostics_color = {
            error = { fg = colors.red },
            warn = { fg = colors.yellow },
            -- info = { fg = colors.purple },
            hint = { fg = colors.cyan },
          },
          padding = { left = 1, right = 1 },
        },
      },
      lualine_x = {
        Snacks.profiler.status(),
        -- stylua: ignore
        {
          function() return require("noice").api.status.command.get() end,
          cond = function() return package.loaded["noice"] and require("noice").api.status.command.has() end,
          color = function() return { fg = Snacks.util.color("Statement") } end,
        },
        -- stylua: ignore
        {
          function() return require("noice").api.status.mode.get() end,
          cond = function() return package.loaded["noice"] and require("noice").api.status.mode.has() end,
          color = function() return { fg = Snacks.util.color("Constant") } end,
        },
        -- stylua: ignore
        {
          function() return "  " .. require("dap").status() end,
          cond = function() return package.loaded["dap"] and require("dap").status() ~= "" end,
          color = function() return { fg = Snacks.util.color("Debug") } end,
        },
        -- stylua: ignore
        {
          require("lazy.status").updates,
          cond = require("lazy.status").has_updates,
          color = function() return { fg = Snacks.util.color("Special") } end,
        },
        {
          "diff",
          symbols = { added = " ", modified = " ", removed = " " },
          padding = { left = 0, right = 1 },
        },
      },
      lualine_y = {
        { location, padding = { left = 1, right = 1 } },
        { lsp, color = { fg = colors.green }, padding = { left = 1, right = 1 } },
      },
      lualine_z = {
        { folder, icon = icons.get("directory", "folder"), padding = { left = 1, right = 0 } },
      },
    }
  end,
}

return {
  "folke/snacks.nvim",
  lazy = false,
  opts = {
    indent = {
      enabled = true,
      indent = {
        char = "│",
        hl = { "darkGrayIndent" },
      },
      scope = { enabled = false },
      chunk = {
        enabled = true,
        hl = { "grayIndent" },
        char = {
          corner_top = "╭",
          corner_bottom = "╰",
          arrow = "",
        },
      },
    },
    styles = {
      -- Wrap the text in the notifications
      notification = {
        wo = { wrap = true },
      },
    },
  },
}

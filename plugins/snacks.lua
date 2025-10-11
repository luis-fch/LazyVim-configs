return {
  "folke/snacks.nvim",
  opts = {
    indent = {
      priority = 1,
      enabled = true,
      chunk = {
        enabled = true,
        char = {
          corner_top = "╭",
          corner_bottom = "╰",
          horizontal = "",
          arrow = "",
        },
      },
      -- filter for buffers to enable indent guides
      filter = function(buf)
        return vim.g.snacks_indent ~= false and vim.b[buf].snacks_indent ~= false and vim.bo[buf].buftype == ""
      end,
    },
    styles = {
      -- Wrap the text in the notifications
      notification = {
        wo = { wrap = true },
      },
    },
  },
}

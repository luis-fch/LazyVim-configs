return {
  "saghen/blink.cmp",
  -- I found snippets annoying, so I prefer to disable them
  -- Also disable text completion, really annoying when writing prose
  -- See: https://cmp.saghen.dev/configuration/snippets#disable-all-snippets
  opts = {
    sources = {
      transform_items = function(_, items)
        local types = require("blink.cmp.types").CompletionItemKind
        return vim.tbl_filter(function(item)
          return item.kind ~= types.Snippet and item.kind ~= types.Text
        end, items)
      end,
    },
  },
}

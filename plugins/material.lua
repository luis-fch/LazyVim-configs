return {
  {
    "kaicataldo/material.vim",
    config = function()
      vim.g.material_theme_style = "darker"
      -- vim.cmd.colorscheme("material")
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "material",
    },
  },
}

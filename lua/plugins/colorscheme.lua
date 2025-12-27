return {
  "neanias/everforest-nvim",
  version = false,
  lazy = false,
  priority = 1000,
  config = function()
    require("everforest").setup({
      background = "hard", -- or "medium"/"hard"
      transparent_background_level = 0,
      italics = false,
      -- any other settings you want
    })

    -- 👇 actually load the theme
    vim.cmd.colorscheme("everforest")
  end,
}


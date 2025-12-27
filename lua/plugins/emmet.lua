
return {
  "mattn/emmet-vim",
  config = function()
    -- Use <C-y>, for expansion in insert mode
    vim.g.user_emmet_expandabbr_key = "<C-y>"
    vim.g.user_emmet_expandword_key = "<C-y>"
    -- Set filetypes for HTML/CSS/Svelte/JSX
    vim.g.user_emmet_settings = {
      html = { ['bem.enabled'] = true },
      svelte = { ['bem.enabled'] = true },
    }
  end,
}

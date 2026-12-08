return {
  "metalelf0/black-metal-theme-neovim",
  lazy = false,
  priority = 1000,
  config = function()
    require("black-metal").setup({
      theme = "emperor",
      transparent = true,
      trve = true, -- dark variants
    })
    require("black-metal").load()
    vim.api.nvim_exec_autocmds("ColorScheme", { pattern = "emperor" })
  end,
}

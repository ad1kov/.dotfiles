-- return {
--   "metalelf0/black-metal-theme-neovim",
--   lazy = false,
--   priority = 1000,
--   config = function()
--     require("black-metal").setup({
--       theme = "darkthrone",
--       transparent = true,
--       -- optional configuration here, e.g.:
--       trve = true, -- switch this to false if you want light variants
--     })
--     require("black-metal").load()
--   end,
-- }

return {
	{
		"binbandit/achroma.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("achroma")
		end,
	},
}

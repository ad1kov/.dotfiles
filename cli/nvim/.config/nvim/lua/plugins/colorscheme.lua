return {
	{
		"stevedylandev/darkmatter-nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd("colorscheme darkmatter")
		end,
	},
}
-- return {
--   "vague-theme/vague.nvim",
--   lazy = false,
--   priority = 1000,
--   config = function()
--     require("vague").setup({
--       transparent = true,
--     })
--     vim.cmd.colorscheme("vague")
--   end,
-- }

-- return {
--   "metalelf0/black-metal-theme-neovim",
--   lazy = false,
--   priority = 1000,
--   config = function()
--     require("black-metal").setup({
--       theme = "emperor",
--       transparent = true,
--       -- optional configuration here, e.g.:
--       trve = true, -- switch this to false if you want light variants
--     })
--     require("black-metal").load()
--   end,
-- }

-- return {
-- 	{
-- 		"binbandit/achroma.nvim",
-- 		lazy = false,
-- 		priority = 1000,
-- 		config = function()
-- 			vim.cmd.colorscheme("achroma")
-- 		end,
-- 	},
-- }

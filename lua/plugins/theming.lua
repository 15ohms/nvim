return
{
	-- Priority 1000 is needed so that the themes are loaded *before* any plugins, so that when a plugin loads, it will apply the theme
	-- To modify which theme is shown automatically on nvim start, go to lua/config/general.lua and search for colorscheme
	{
		'rebelot/kanagawa.nvim',
		lazy = false,
		priority = 1000,
	},
	{
		'catppuccin/nvim',
		lazy = false,
		name = 'catppuccin',
		priority = 1000,
	},
	{
		'folke/tokyonight.nvim',
		lazy = false,
		priority = 1000,
	},
}

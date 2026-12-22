-- Entirely decicated to telescope
return
{
	{
		'nvim-telescope/telescope.nvim',
		version = '*',
		dependencies = {
			'nvim-lua/plenary.nvim',
			'nvim-tree/nvim-web-devicons',
			'BurntSushi/ripgrep',
			{
				'nvim-telescope/telescope-fzf-native.nvim', build = 'make'
			},
		}
	}
}

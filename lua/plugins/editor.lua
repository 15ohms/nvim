-- Reserved for editor related things. In the direct sense. E.G. Status bar (optional file manager)
return
{
	{
		'nvim-lualine/lualine.nvim', -- config in lua/config/editor.lua due to needing require statement
		dependencies = {
			'nvim-tree/nvim-web-devicons'
		},
	}
}

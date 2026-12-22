-- Dedicated for QOL and editing related things that **ARE NOT** the LSP and completion
return
{
	{
		'windwp/nvim-autopairs',
		event = "InsertEnter",
		config = true
	},
	{
		'lukas-reineke/indent-blankline.nvim',
		main = 'ibl',
		---@module 'ibl'
		---@type ibl.config
		opts = {},
	},
}

-- LSPs Should be install SYSTEM LEVEL!!!!
return {
	{
  "mason-org/mason-lspconfig.nvim",
  opts = {
    ensure_installed = { "lua_ls" },
  },
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "neovim/nvim-lspconfig",
  },
},
  {
    "williamboman/mason.nvim",
    lazy = false,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    lazy = false,
    dependencies = { "mason.nvim" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls" },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = { "mason-lspconfig.nvim" },
    init = function()
      -- This runs AFTER the plugin loads, before config
      require("config.lsp")
    end,
  },
}


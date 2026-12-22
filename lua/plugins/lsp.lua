return {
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
	{
  "pixelsandpointers/slang.nvim",
  dependencies = {
    "neovim/nvim-lspconfig",
    "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    auto_format = true,
    inlay_hints = true,
    slangd_path = "/home/bence/storage/vulkansdk/1.4.357.0/x86_64/bin/slangd",
  },
}
}


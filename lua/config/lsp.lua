vim.lsp.config('lua-language-server', {
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
    }
  }
})

vim.lsp.config('pyright', {
  settings = { python = { pythonPath = '/usr/bin/python3' } }
})
vim.lsp.enable('lua_ls')


vim.lsp.config('gopls', {})

vim.lsp.config("clangd", {
  cmd = { "clangd", "--function-arg-placeholders=false" },
})

vim.lsp.enable("clangd")


vim.lsp.config("neocmake", {
    -- Some config
    -- If none, just enable it
})
vim.lsp.enable("neocmake")

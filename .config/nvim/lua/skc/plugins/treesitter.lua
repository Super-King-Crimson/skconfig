local parsers = {
  "rust",
  "javascript",
  "c",
  "json",
  "lua",
  "luau",
  "markdown",
  "json",
  "bash",
}

-- Highlight, edit, and navigate code
return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require('nvim-treesitter').install(parsers)

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup("SKC_TreesitterStart", { clear = true }),
      pattern = parsers,
      callback = function()
        vim.treesitter.start()

        vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
        vim.wo.foldmethod = 'expr'
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}

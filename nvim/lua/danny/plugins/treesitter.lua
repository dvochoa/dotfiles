return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    -- Keep this list alphabetized
    require("nvim-treesitter").install({
      "bash",
      "c_sharp",
      "css",
      "go",
      "html",
      "javascript",
      "json",
      "lua",
      "markdown",
      "markdown_inline",
      "python",
      "ruby",
      "scala",
      "thrift",
      "tsx",
      "typescript",
      "vim",
      "vimdoc",
      "yaml",
      "zsh",
    })

    -- Use Tree-sitter indentation only for languages with indentation queries
    vim.api.nvim_create_autocmd("FileType", {
      callback = function()
        pcall(vim.treesitter.start)
        local language = vim.treesitter.language.get_lang(vim.bo.filetype)
        if language and vim.treesitter.query.get(language, "indents") then
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}

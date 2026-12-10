return {
  'stevearc/conform.nvim',
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  opts = {
    formatters_by_ft = {
      -- Conform will run the first available formatter
      cs = { "clang_format" },
      javascript = { "prettierd", "prettier", stop_after_first = true },
      typescript = { "prettierd", "prettier", stop_after_first = true },
      json = { "prettierd", "prettier", stop_after_first = true },
      yaml = { "prettierd", "prettier", stop_after_first = true },
      markdown = { "prettierd", "prettier", stop_after_first = true },
      -- "swift" runs `swift format` (Xcode 16+); "swift_format" wants a
      -- standalone swift-format binary that isn't on PATH.
      swift = { "swift" },
    },
    -- thriftls's formatter rewrites indent/alignment, so skip thrift.
    format_on_save = function(bufnr)
      if vim.bo[bufnr].filetype == "thrift" then return end
      local lsp_format = vim.bo[bufnr].filetype == "cs" and "never" or "fallback"
      return { timeout_ms = 500, lsp_format = lsp_format }
    end,
  }
}

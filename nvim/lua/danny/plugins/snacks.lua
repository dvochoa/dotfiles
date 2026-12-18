-- Image previews via the kitty graphics protocol (Ghostty supports it).
-- Non-PNG formats need ImageMagick. Debug with `:checkhealth snacks`.
return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    image = { enabled = true },
    -- Disables treesitter/LSP/etc. on huge files so nvim doesn't freeze
    bigfile = { enabled = true },
  },
  keys = {
    { "<leader>go", function() Snacks.gitbrowse() end, mode = { "n", "x" }, desc = "Open in GitHub" },
  },
}

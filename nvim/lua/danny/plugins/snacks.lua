-- Image previews via the kitty graphics protocol (Ghostty supports it).
-- Non-PNG formats need ImageMagick. Debug with `:checkhealth snacks`.
return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    image = { enabled = true },
  },
}

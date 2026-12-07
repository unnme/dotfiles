---@type LazySpec
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      hidden = true,
      ignored = false,
      exclude = { "**/node_modules/**", "**/.venv/**" },
      sources = {
        explorer = {
          win = {
            list = {
              keys = {
                ["<Right>"] = "confirm",
                ["<Left>"] = "explorer_close",
              },
            },
          },
        },
      },
    },
  },
}

return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          files = { hidden = true, ignored = true },
          grep = { hidden = true, ignored = true },
          grep_word = { hidden = true, ignored = true },
          explorer = {
            hidden = true,
            ignored = true,
            layout = { layout = { position = "right" } },
          },
        },
        win = {
          input = {
            keys = {
              ["<a-h>"] = false,
              ["<a-i>"] = false,
              ["<F3>"] = { "toggle_hidden", mode = { "i", "n" } },
              ["<F4>"] = { "toggle_ignored", mode = { "i", "n" } },
            },
          },
          list = {
            keys = {
              ["<a-h>"] = false,
              ["<a-i>"] = false,
              ["<F3>"] = "toggle_hidden",
              ["<F4>"] = "toggle_ignored",
            },
          },
        },
      },
    },
  },
}

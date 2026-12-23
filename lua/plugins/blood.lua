-- Blood (https://blood-lang.org): language server and highlighting.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        blood = {
          mason = false, -- ships with the toolchain
          cmd = { "blood", "lsp" },
          filetypes = { "blood" },
          root_markers = { "package.blood" },
        },
      },
    },
  },

  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      vim.filetype.add({ extension = { blood = "blood" } })

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "blood",
        callback = function()
          vim.bo.commentstring = "// %s"
        end,
      })

      -- nvim-treesitter does not know this parser; it fires TSUpdate before every install.
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          require("nvim-treesitter.parsers").blood = {
            install_info = {
              url = "https://github.com/anomalyco/tree-sitter-blood",
              revision = "53868306130cb4039580b2d12bf9d57684f93ab8",
              queries = "queries",
            },
          }
        end,
      })
    end,
    opts = { ensure_installed = { "blood" } },
  },
}

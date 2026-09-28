return {
  -- 1. markdownlint: only enable when a config file is present
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        ["markdownlint-cli2"] = {
          condition = function(ctx)
            return vim.fs.find({
              ".markdownlint.json",
              ".markdownlint.yaml",
              ".markdownlint.yml",
              ".markdownlint.jsonc",
              ".markdownlintrc",
              ".markdownlint-cli2.jsonc",
              ".markdownlint-cli2.yaml",
              ".markdownlint-cli2.cjs",
              ".markdownlint-cli2.mjs",
            }, { path = ctx.filename, upward = true })[1] ~= nil
          end,
        },
        shellcheck = {
          condition = function(ctx)
            return vim.fs.find({ ".shellcheckrc", "shellcheckrc" }, { path = ctx.filename, upward = true })[1] ~= nil
          end,
        },
      },
    },
  },

  -- 2. shellcheck (bashls): disable shellcheck if no .shellcheckrc is found
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = {
          before_init = function(params, config)
            local root = params.rootUri and vim.uri_to_fname(params.rootUri) or params.rootPath or vim.uv.cwd()
            local has_config = vim.fs.find({ ".shellcheckrc", "shellcheckrc" }, { path = root, upward = true })[1] ~= nil
            config.settings = config.settings or {}
            config.settings.bashIde = config.settings.bashIde or {}
            config.settings.bashIde.shellcheckPath = has_config and "shellcheck" or ""
          end,
        },
      },
    },
  },
}

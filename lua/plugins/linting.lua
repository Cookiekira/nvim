return {
  -- 1. markdownlint: only enable when a config file is present
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        ["markdownlint-cli2"] = {
          condition = function(ctx)
            return vim.fs.root(ctx.filename, function(name)
              return name:match("^%.markdownlint") ~= nil
            end) ~= nil
          end,
        },
        shellcheck = {
          condition = function(ctx)
            return vim.fs.root(ctx.filename, { ".shellcheckrc", "shellcheckrc" }) ~= nil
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
            local has_config = vim.fs.root(root, { ".shellcheckrc", "shellcheckrc" }) ~= nil
            config.settings = config.settings or {}
            config.settings.bashIde = config.settings.bashIde or {}
            config.settings.bashIde.shellcheckPath = has_config and "shellcheck" or ""
          end,
        },
      },
    },
  },
}

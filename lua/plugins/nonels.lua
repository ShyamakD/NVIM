return {
  "nvimtools/none-ls.nvim",
  dependencies = {
    "nvimtools/none-ls-extras.nvim",
    "jayp0521/mason-null-ls.nvim",
  },
  config = function()
    local null_ls = require("null-ls")
    local formatting = null_ls.builtins.formatting
    local diagnostics = null_ls.builtins.diagnostics

    -- Install formatters/linters including clang-format
    require("mason-null-ls").setup({
      ensure_installed = {
        "prettier",
        "stylua",
        "eslint_d",
        "shfmt",
        "checkmake",
        "ruff",
        "goimports",
        "golangci-lint",
        "clang-format", -- ✔ C/C++ formatting
      },
      automatic_installation = true,
    })

    local sources = {
      -------------------------------------------------------------------------
      -- C / C++ formatting (clang-format)
      -------------------------------------------------------------------------
      formatting.clang_format.with({
        filetypes = { "c", "cpp", "h", "hpp" },

        -- You may change this to: "LLVM", "Chromium", "Mozilla", "Microsoft"
        -- or rely on a project .clang-format file.
        extra_args = {
          "--style=Google",
          -- Uncomment below to auto-detect .clang-format file:
          -- "--fallback-style=LLVM",
        },
      }),

      -------------------------------------------------------------------------
      -- Go
      -------------------------------------------------------------------------
      formatting.goimports,
      diagnostics.golangci_lint,

      -------------------------------------------------------------------------
      -- Makefile
      -------------------------------------------------------------------------
      diagnostics.checkmake,

      -------------------------------------------------------------------------
      -- JS / TS / Svelte / Frontend
      -------------------------------------------------------------------------
      formatting.prettier.with({
        filetypes = {
          "html",
          "json",
          "yaml",
          "markdown",
          "javascript",
          "typescript",
          "javascriptreact",
          "typescriptreact",
          "svelte",
          "css",
          "scss",
        },
      }),

      -------------------------------------------------------------------------
      -- Lua
      -------------------------------------------------------------------------
      formatting.stylua,

      -------------------------------------------------------------------------
      -- Shell
      -------------------------------------------------------------------------
      formatting.shfmt.with({ args = { "-i", "4" } }),

      -------------------------------------------------------------------------
      -- Terraform
      -------------------------------------------------------------------------
      formatting.terraform_fmt,

      -------------------------------------------------------------------------
      -- Python (Ruff)
      -------------------------------------------------------------------------
      require("none-ls.formatting.ruff").with({
        extra_args = { "--extend-select", "I" },
      }),
      require("none-ls.formatting.ruff_format"),
    }

    local augroup = vim.api.nvim_create_augroup("LspFormatting", {})

    null_ls.setup({
      sources = sources,
      on_attach = function(client, bufnr)
        if client.supports_method("textDocument/formatting") then
          vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })
          vim.api.nvim_create_autocmd("BufWritePre", {
            group = augroup,
            buffer = bufnr,
            callback = function()
              vim.lsp.buf.format({ async = false })
            end,
          })
        end
      end,
    })
  end,
}

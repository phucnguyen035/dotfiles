-- `biome-check` comes from LazyVim's `lang.typescript.biome` extra. `oxfmt` is
-- added here instead of the `lang.typescript.oxc` extra, which runs it in every
-- project, even ones formatted by Biome.
---@param opts conform.setupOpts
local setup_oxfmt = function(opts)
  local support = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "json",
    "jsonc",
    "vue",
    "svelte",
    "astro",
  }

  opts.formatters_by_ft = opts.formatters_by_ft or {}

  for _, ft in ipairs(support) do
    opts.formatters_by_ft[ft] = opts.formatters_by_ft[ft] or {}
    ---@diagnostic disable-next-line: param-type-mismatch
    table.insert(opts.formatters_by_ft[ft], "oxfmt")
  end

  opts.formatters = opts.formatters or {}
  opts.formatters.oxfmt = {
    require_cwd = true,
  }
end

---@param opts conform.setupOpts
local setup_python_formatter = function(opts)
  opts.formatters_by_ft = opts.formatters_by_ft or {}

  opts.formatters_by_ft.python = {
    "ruff_fix",
    "ruff_format",
    "ruff_organize_imports",
  }
end

return {
  "stevearc/conform.nvim",
  opts = function(_, opts)
    setup_oxfmt(opts)
    setup_python_formatter(opts)
  end,
}

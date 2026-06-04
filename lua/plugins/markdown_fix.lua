return {
  -- Desactivar el linter para markdown para evitar mensajes como MD012
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        markdown = {},
      },
    },
  },
}

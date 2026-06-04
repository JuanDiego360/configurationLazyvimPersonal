return {
  -- Asegurar que treesitter tenga el parser de Nim
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, { "nim" })
      end
    end,
  },
  -- Configurar el servidor de lenguaje para Nim (nimlsp)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        nimlsp = {},
      },
    },
  },
  -- Configurar nvim-cmp para autocompletado si fuera necesario (opcional)
}

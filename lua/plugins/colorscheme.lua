return {
  -- Everforest: tema verde con fondo personalizado
  {
    "neanias/everforest-nvim",
    version = false,
    lazy = false,
    priority = 1000,
    config = function()
      require("everforest").setup({
        background = "medium",
        transparent_background_level = 2,
        italics = true,
        diagnostic_text_highlight = true,
        diagnostic_virtual_text = "coloured",

        -- Fondo verde visible (no el negro/gris por defecto)
        colours_override = function(palette)
          -- Fondos principales: verdes oscuros pero claramente verdes
          palette.bg_dim = "#19281e"  -- fondo de areas inactivas
          palette.bg0   = "#1e3025"  -- fondo principal
          palette.bg1   = "#24382c"  -- UI ligeramente mas claro
          palette.bg2   = "#2b4033"  -- barras, pestañas
          palette.bg3   = "#32493b"  -- elementos hover
          palette.bg4   = "#395142"  -- mas claro
          palette.bg5   = "#405a4a"  -- mas claro aun
          -- Verde para highlights
          palette.bg_green = "#2d4533"
        end,
      })
      vim.cmd.colorscheme("everforest")
    end,
  },

  -- Decirle a LazyVim que el colorscheme es everforest
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "everforest",
    },
  },
}

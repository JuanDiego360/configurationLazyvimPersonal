return {
  -- Integración de Avante con Hermes Agent
  {
    "yetone/avante.nvim",
    event = "VeryLazy",
    lazy = false,
    version = false,
    opts = {
      provider = "hermes",
      auto_suggestions_provider = "hermes",
      providers = {
        hermes = {
          __inherited_from = "openai",
          endpoint = "http://localhost:8000/v1", 
          model = "minimax-m2.7",
          api_key_name = "HERMES_API_KEY",
        },
      },
    },
    build = "make",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "stevearc/dressing.nvim",
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
      {
        "HakonHarnes/img-clip.nvim",
        event = "VeryLazy",
        opts = {
          default = {
            embed_image_as_base64 = false,
            prompt_for_file_name = false,
            drag_and_drop = { insert_mode = true },
            use_absolute_path = true,
          },
        },
      },
    },
    keys = {
      { "<leader>aa", function() require("avante.api").ask() end, desc = "Avante: Preguntar a Hermes", mode = { "n", "v" } },
      { "<leader>ae", function() require("avante.api").edit() end, desc = "Avante: Editar código", mode = "v" },
      { "<leader>ar", function() require("avante.api").refresh() end, desc = "Avante: Refrescar" },
    },
  },
}

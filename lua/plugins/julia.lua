return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        julials = {
          root_dir = function(fname)
            if type(fname) == "number" then
              fname = vim.api.nvim_buf_get_name(fname)
            end
            local util = require("lspconfig.util")
            return util.root_pattern("Project.toml", "JuliaProject.toml")(fname)
              or util.find_git_ancestor(fname)
              or vim.fs.dirname(fname)
          end,
        },
      },
    },
  },
}

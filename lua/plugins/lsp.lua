-- lua/plugins/lsp.lua
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Pyright is the Python server. Do not let Mason start pylsp too.
        pylsp = { enabled = false },
        pyright = {
          -- Use the .venv of the project (uv), also when it is not active in the shell.
          before_init = function(_, config)
            if not config.root_dir then
              return
            end
            -- Search upward, because a uv workspace keeps .venv in its top folder.
            local venv = vim.fs.find(".venv", {
              path = config.root_dir,
              upward = true,
              type = "directory",
              stop = vim.uv.os_homedir(),
            })[1]
            local python = venv and vim.fs.joinpath(venv, "bin", "python")
            if python and vim.fn.executable(python) == 1 then
              config.settings.python.pythonPath = python
            end
          end,
        },
      },
    },
  },
}

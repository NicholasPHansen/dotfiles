-- Edit .ipynb files as notebooks with real Jupyter kernels (Rust backend, downloaded on install/update).
return {
  "sheng-tse/jupynvim",
  build = function(plugin)
    local install = loadfile(plugin.dir .. "/lua/jupynvim/install.lua")()
    install.run(plugin)
  end,
  config = function()
    require("jupynvim").setup({
      log_level = "info",
      image_renderer = "kitty", -- "placeholder", "kitty", or "text"
    })
  end,
}

return {
  dir = "~/dev/projects/vimstar/vimstar-plugin",
  name = "vimstar",
  dev = true,
  config = function()
    require("vimstar").setup()
    vim.api.nvim_create_user_command("VimstarReload", function()
      for k in pairs(package.loaded) do
        if k:match("^vimstar") then
          package.loaded[k] = nil
        end
      end
      local ok, err = pcall(function()
        require("vimstar").setup()
      end)
      if ok then
        vim.notify("vimstar reloaded", vim.log.levels.INFO)
      else
        vim.notify("vimstar reload failed:\n" .. err, vim.log.levels.ERROR)
      end
    end, { desc = "Reload vimstar plugin" })
  end,
}

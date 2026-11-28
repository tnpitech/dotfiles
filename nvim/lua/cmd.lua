vim.api.nvim_create_user_command("PackClean", function()
  local unused = vim.iter(vim.pack.get())
    :filter(function(p) return not p.active end)
    :map(function(p) return p.spec.name end)
    :totable()
  if #unused == 0 then
    vim.notify("PackClean: no unused plugins", vim.log.levels.INFO)
    return
  end
  local msg = "Delete unused plugins?\n  " .. table.concat(unused, "\n  ")
  if vim.fn.confirm(msg, "&Yes\n&No", 2) == 1 then
    vim.pack.del(unused)
    vim.notify("PackClean: deleted " .. table.concat(unused, ", "), vim.log.levels.INFO)
  end
end, { desc = "Delete plugins not in vim.pack.add()" })

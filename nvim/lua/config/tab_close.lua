-- хранение последней вкладки
local last_tab = 1

vim.api.nvim_create_autocmd("TabEnter", {
  callback = function()
    local current = vim.fn.tabpagenr()
    if current ~= last_tab then
      vim.g.prev_tab = last_tab
      last_tab = current
    end
  end,
})

-- закрытие с возвратом
vim.keymap.set("n", "<C-w><C-w>", function()
  local prev = vim.g.prev_tab
  vim.cmd("bd")
  if prev and prev <= vim.fn.tabpagenr("$") then
    vim.cmd("tabnext " .. prev)
  end
end)

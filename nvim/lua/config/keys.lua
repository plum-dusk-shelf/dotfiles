-- Переменные
-- Переменная для настройки опций Neovim
-- Все время использовать vim.opt - не удобно, поэтому сделаем алиас
local opt = vim.opt
local g = vim.g

--Поиск
-- Игнорировать регистр при поиске
-- Если теперь введем "IGNORE", то он найдет и "ignore"
opt.ignorecase = true

-- Не игнорировать регистр, если есть символы в верхнем регистре
-- Если напишем "Ignore", то он будет искать только "Ignore"
opt.smartcase = true

-- Подсвечивать найденные текстовые объекты
opt.showmatch = true

-- Табуляции
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true


--Настройка панелей 
-- Вертикальные сплиты становятся справа
opt.splitright = true
-- Горизонтальные сплиты становятся снизу
opt.splitbelow = true

-- Используем системный буфер обмена
opt.clipboard = 'unnamedplus'

-- Отключаем дополнение файлов в конце
opt.fixeol = false

-- Автодополнение (встроенное в Neovim)
opt.completeopt = 'menuone,noselect'

-- Не автокомментировать новые линии при переходе на новую строку
vim.cmd [[autocmd BufEnter * set fo-=c fo-=r fo-=o]]
vim.opt.formatoptions:remove({ 'c', 'r', 'o' })

-- Закрывать буффер
-- vim.keymap.set('n', '<C-w><C-w>', ':bd<CR>', { noremap = true, silent = true })
vim.keymap.set('n', 'gw', ':bp|bd #<CR>', { noremap = true, silent = true })

-- Запускать python код по контрол-р
--vim.keymap.set('n', '<A-r>', ':w| vsplit | term py %<CR>', { noremap = true, silent = false })
vim.keymap.set('n', '<A-r>', function()
  local file = vim.fn.expand('%:p')
  local cur = vim.fn.tabpagenr()

  vim.cmd.write()
  vim.cmd.tabnew()
  vim.cmd('term py ' .. file)
  vim.cmd('tabmove ' .. cur)
end)

-- Telescope
vim.keymap.set({'n', 'v', 'i'}, '<A-f>', ':Telescope<CR>', { noremap = true, silent = false })
vim.keymap.set('n', ',f', ':Telescope find_files<CR>', { noremap = true })
vim.keymap.set('n', ',g', ':Telescope live_grep<CR>', { noremap = true })

-- Использовать системный буффер обмена 
vim.opt.clipboard = "unnamedplus"

-- Переключение между буфферами
vim.keymap.set("n", "]b", "<cmd>bnext<CR>", { desc = "Next Buffer" })
vim.keymap.set("n", "[b", "<cmd>bprevious<CR>", { desc = "Previous Buffer" })

-- Новая вкладка
vim.keymap.set("n", "<A-n>", "<cmd>tabnew<CR>", { desc = "Next Buffer" })

-- jk as escape
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode with jk" })
vim.keymap.set("i", "kj", "<Esc>", { desc = "Exit insert mode with jk" })

-- Переключение вкладок
vim.keymap.set('n', 'H', 'gT', { noremap = true })
vim.keymap.set('n', 'L', 'gt', { noremap = true })

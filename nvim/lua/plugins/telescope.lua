return {
  'nvim-telescope/telescope.nvim',
  dependencies = {
    'nvim-lua/plenary.nvim',
    {
      'nvim-telescope/telescope-fzf-native.nvim',
      -- Сборка нативного C-модуля (требуется установленный make и компилятор gcc/clang)
      build = 'make',
      -- Если вы на Windows и используете CMake вместо make, раскомментируйте строку ниже:
      -- build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release',
    },
  },
  config = function()
    local telescope = require('telescope')

    telescope.setup({
      extensions = {
        fzf = {
          fuzzy = true,                   -- включить нечеткий поиск
          override_generic_sorter = true, -- заменить стандартный сортировщик
          override_file_sorter = true,    -- заменить сортировщик файлов
          case_mode = 'smart_case',       -- умный регистр (как в Vim)
        },
      },
    })

    -- Обязательно загружаем расширение ПОСЛЕ вызова setup()
    telescope.load_extension('fzf')
  end,
}


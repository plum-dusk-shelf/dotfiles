return {
  "nvim-tree/nvim-tree.lua",
  dependencies = {
    "nvim-tree/nvim-web-devicons"
  },

  cmd = { "NvimTreeToggle", "NvimTreeFindFile" },

  keys = {
    { "<leader>e", "<cmd>NvimTreeToggle<CR>" },
    { "<leader>f", "<cmd>NvimTreeFindFile<CR>" },
  },

  config = function()
    require("nvim-tree").setup({
      view = {
        width = 30,
        side = "left",
      },
    })
  end
}

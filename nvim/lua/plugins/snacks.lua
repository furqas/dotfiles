return {
  "folke/snacks.nvim",
  lazy = false,
  priority = 900,
  opts = {
    picker = {
      enabled = true,
      sources = {
        files = { hidden = true },
        grep = { hidden = true },
        explorer = { hidden = true, follow_file = true, jump = { close = true } },
      },
    },
    explorer = { enabled = true, replace_netrw = true },
    bufdelete = { enabled = true },
  },
  keys = {
    { "<leader><space>", function() Snacks.picker.files() end, desc = "Buscar arquivos" },
    { "<leader>ff", function() Snacks.picker.files() end, desc = "Buscar arquivos" },
    { "<leader>/", function() Snacks.picker.grep() end, desc = "Buscar texto no projeto" },
    { "<leader>fw", function() Snacks.picker.grep_word() end, desc = "Buscar palavra sob o cursor", mode = { "n", "x" } },
    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Arquivos abertos" },
    { "<leader>fr", function() Snacks.picker.recent() end, desc = "Arquivos recentes" },
    { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Arquivos alterados (git)" },
    { "<leader>e", function() Snacks.explorer({ cwd = vim.g.project_root }) end, desc = "Árvore de arquivos" },
    { "<leader>bd", function() Snacks.bufdelete() end, desc = "Fechar arquivo atual" },
    { "<leader>bo", function() Snacks.bufdelete.other() end, desc = "Fechar os outros arquivos" },
  },
}

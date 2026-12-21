local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<cr>")
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Salvar" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Fechar" })

map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Próximo arquivo aberto" })
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Arquivo aberto anterior" })

map("n", "<leader>tn", "<cmd>tabnew<cr>", { desc = "Nova aba" })
map("n", "<leader>tc", "<cmd>tabclose<cr>", { desc = "Fechar aba" })
map("n", "<leader>to", "<cmd>tabonly<cr>", { desc = "Fechar as outras abas" })
map("n", "]t", "<cmd>tabnext<cr>", { desc = "Próxima aba" })
map("n", "[t", "<cmd>tabprevious<cr>", { desc = "Aba anterior" })

map("n", "<leader>uw", function()
  local wrap = not vim.wo.wrap
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if vim.wo[win].diff or win == vim.api.nvim_get_current_win() then
      vim.wo[win].wrap = wrap
    end
  end
end, { desc = "Quebrar linhas longas (liga/desliga)" })

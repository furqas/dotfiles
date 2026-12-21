vim.lsp.enable({ "gopls", "jdtls" })

vim.diagnostic.config({
  virtual_text = false,
  severity_sort = true,
  float = { border = "rounded" },
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc, nowait = true })
    end
    map("gd", function() Snacks.picker.lsp_definitions() end, "Ir para a definição")
    map("gr", function() Snacks.picker.lsp_references() end, "Quem usa")
    map("gI", function() Snacks.picker.lsp_implementations() end, "Implementações")
    map("gy", function() Snacks.picker.lsp_type_definitions() end, "Definição do tipo")
    map("<leader>ss", function() Snacks.picker.lsp_symbols() end, "Símbolos do arquivo")
    map("<leader>sS", function() Snacks.picker.lsp_workspace_symbols() end, "Classes e métodos do projeto")
    map("<leader>cd", vim.diagnostic.open_float, "Ver erro da linha")
  end,
})

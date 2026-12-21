return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(buf)
        local gs = require("gitsigns")
        local map = function(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
        end
        map("]c", function() gs.nav_hunk("next") end, "Próxima alteração")
        map("[c", function() gs.nav_hunk("prev") end, "Alteração anterior")
        map("<leader>gp", gs.preview_hunk, "Ver alteração")
        map("<leader>gr", gs.reset_hunk, "Desfazer alteração")
        map("<leader>gb", gs.blame_line, "Blame da linha")
      end,
    },
  },
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Revisar alterações" },
      { "<leader>gD", "<cmd>DiffviewOpen HEAD~1<cr>", desc = "Revisar último commit" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Histórico do arquivo" },
      { "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Fechar revisão" },
      {
        "<leader>gm",
        function()
          Snacks.picker.git_branches({
            all = true,
            title = "Comparar com a branch",
            win = { input = { keys = { ["<c-a>"] = false, ["<c-x>"] = false } } },
            confirm = function(picker, item)
              picker:close()
              if item and item.branch then
                vim.cmd("DiffviewOpen " .. item.branch .. "...HEAD")
              end
            end,
          })
        end,
        desc = "Revisar a branch contra outra branch",
      },
    },
    opts = { enhanced_diff_hl = true },
  },
}

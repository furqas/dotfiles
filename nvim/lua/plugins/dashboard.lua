return {
  "folke/snacks.nvim",
  opts = {
    dashboard = {
      enabled = true,
      preset = {
        header = [[
    _   __                _         
   / | / /__  ____ _   __(_)___ ___ 
  /  |/ / _ \/ __ \ | / / / __ `__ \
 / /|  /  __/ /_/ / |/ / / / / / / /
/_/ |_/\___/\____/|___/_/_/ /_/ /_/ ]],
        keys = {
          { icon = " ", key = "f", desc = "Find file", action = ":lua Snacks.picker.files()" },
          { icon = " ", key = "g", desc = "Grep", action = ":lua Snacks.picker.grep()" },
          { icon = " ", key = "r", desc = "Recent", action = ":lua Snacks.picker.recent()" },
          { icon = " ", key = "e", desc = "Explorer", action = ":lua Snacks.explorer({ cwd = vim.g.project_root })" },
          { icon = " ", key = "d", desc = "Review", action = ":DiffviewOpen" },
          { icon = " ", key = "s", desc = "Changes", action = ":lua Snacks.picker.git_status()" },
          { icon = " ", key = "n", desc = "New file", action = ":ene | startinsert" },
          { icon = " ", key = "c", desc = "Config", action = ":e $MYVIMRC" },
          { icon = "󰒲 ", key = "l", desc = "Plugins", action = ":Lazy" },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
      },
      sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 1 },
        { section = "startup" },
      },
    },
  },
}

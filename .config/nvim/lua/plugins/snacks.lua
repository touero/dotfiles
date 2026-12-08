return {
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = [[
                                                                       
                                                                     
       ████ ██████           █████      ██                     
      ███████████             █████                             
      █████████ ███████████████████ ███   ███████████   
     █████████  ███    █████████████ █████ ██████████████   
    █████████ ██████████ █████████ █████ █████ ████ █████   
  ███████████ ███    ███ █████████ █████ █████ ████ █████  
 ██████  █████████████████████ ████ █████ █████ ████ ██████ 
                                                                       
                                                                       
                           weiensong touero                            
]],
          -- stylua: ignore
          keys = {
            { icon = "󰮗 ", key = "f", desc = "Find file", action = ":lua Snacks.dashboard.pick('files')" },
            { icon = " ", key = "e", desc = "File explorer", action = ":Neotree toggle" },
            { icon = " ", key = "w", desc = "Find word", action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = "󰑓 ", key = "r", desc = "Recent", action = ":lua Snacks.dashboard.pick('oldfiles')" },
            { icon = "󰇥 ", key = "y", desc = "Yazi", action = ":Yazi" },
            { icon = " ", key = "c", desc = "Git Diff", action = ":lua Snacks.picker.git_diff()" },
            { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
            { icon = " ", key = "m", desc = "Mason", action = ":Mason" },
            { icon = "󰿅 ", key = "q", desc = "Quit", action = ":qa" },
          },
        },
        sections = {
          { section = "header", padding = 2 },
          { section = "keys", gap = 1, padding = 1 },
          function()
            local stats = require("lazy").stats()
            local ms = (math.floor(stats.startuptime * 100 + 0.5)) / 100
            return {
              align = "center",
              padding = 1,
              text = {
                { "󱐌 ", hl = "SnacksDashboardIcon" },
                { stats.count .. " plugins loaded in " .. ms .. " ms", hl = "SnacksDashboardFooter" },
              },
            }
          end,
        },
      },
    },
  },
}

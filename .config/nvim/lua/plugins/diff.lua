return {
  {
    "nvim-mini/mini.diff",
    event = "VeryLazy",
    config = function()
      require("mini.diff").setup({
        view = {
          -- show whole reference part above whole buffer part, as in `git diff`
          overlay_style = "hunk",
        },
        mappings = {
          -- same keymaps as codediff.nvim
          goto_next = "]c",
          goto_prev = "[c",
        },
      })
    end,
  },
  {
    "gitsigns.nvim",
    opts = {
      -- disable the ▎/+/- symbol column; line-number coloring is mini.diff's job
      signcolumn = false,
    },
  },
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>gd", function() Snacks.picker.git_diff() end, desc = "Git Diff (Hunks)" },
      { "<leader>go", function() MiniDiff.toggle_overlay() end, desc = "Toggle Diff Overlay" },
    },
  },
}

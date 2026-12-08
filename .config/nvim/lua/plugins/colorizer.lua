return {
  "catgoose/nvim-colorizer.lua",
  -- name avoids dir collision with the old norcalli/nvim-colorizer.lua clone
  name = "colorizer",
  event = "BufReadPre",
  opts = {
    filetypes = { "*" },
    options = {
      parsers = {
        -- css preset: hex, names, rgb()/hsl()/oklch(), var(--name) resolution
        css = true,
      },
      display = {
        mode = "background", -- "foreground" | "underline" | "virtualtext"
      },
    },
  },
}

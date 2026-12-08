-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.api.nvim_set_keymap("i", "jk", "<Esc>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("i", "jkf", "<Esc>:wq<CR>", { silent = true })

vim.api.nvim_set_keymap("n", ";", ":", {})
vim.api.nvim_set_keymap("x", ";", ":", { expr = true })
vim.api.nvim_set_keymap("n", "<Tab>", ">>", {})
vim.api.nvim_set_keymap("n", "<S-Tab>", "<<", {})
vim.api.nvim_set_keymap("n", "<CR>", ":normal o<CR>", {})
vim.api.nvim_set_keymap("n", "<S-Enter>", ":normal O<CR>", {})

vim.api.nvim_set_keymap("v", "<Tab>", ">gv", { noremap = true, silent = true })
vim.api.nvim_set_keymap("v", "<S-Tab>", "<gv", { noremap = true, silent = true })

vim.api.nvim_set_keymap("c", "w!!", "w !sudo tee % >/dev/null", { noremap = true })

if vim.g.vscode then
  vim.api.nvim_set_keymap(
    "n",
    "<leader>f",
    "<Cmd>call VSCodeNotify('workbench.action.gotoSymbol')<CR>",
    { noremap = true, silent = true }
  )
end

vim.api.nvim_set_keymap("n", "<leader>au", "", {
  noremap = true,
  silent = true,
  callback = function()
    local path = vim.fn.expand("%:p")
    path = path:gsub(".*/dotfiles", "$HOME")
    path = path:gsub("^" .. vim.env.HOME, "$HOME")

    local lines = {
      "# " .. path,
      "# @Author: weiensong(touero) <ensongwei@gmail.com>",
      "# @Since: " .. os.date("%Y"),
      "# @Description: ",
      "",
    }

    vim.api.nvim_put(lines, "l", false, true)
  end,
})

-- <leader>q is LazyVim's quit/session prefix (<leader>qq, <leader>qs, <leader>ql, ...),
-- so the custom smart-close lives on <leader>Q instead.
vim.keymap.set("n", "<leader>Q", function()
  local buf = vim.api.nvim_get_current_buf()
  local wins = vim.fn.win_findbuf(buf)

  if #wins > 1 then
    vim.cmd("bdelete " .. buf)
  else
    if vim.fn.winnr("$") == 1 then
      vim.cmd("bdelete " .. buf)
    else
      vim.cmd("close")
    end
  end
end, { silent = true, desc = "close current window buffer" })

return {
  "iamcco/markdown-preview.nvim",
  cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  build = "cd app && npm install",
  init = function()
    vim.g.mkdp_filetypes = { "markdown" }

    vim.g.mkdp_auto_close = 1

    vim.g.mkdp_preview_options = {
      sync_scroll_type = "middle",
      hide_yaml_meta = 1,
      disable_sync_scroll = 0,
    }

    vim.g.mkdp_page_title = "「${name}」"

    vim.g.mkdp_theme = "dark"

    -- listen on all interfaces so the browser on the SSH client can reach it
    vim.g.mkdp_open_to_the_world = 1
    vim.g.mkdp_port = "6254"

    -- open with the client's default browser; in an SSH session this runs
    -- xdg-open/open on the local machine, pointing at the server IP:6254
    vim.g.mkdp_browserfunc = "g:MkdpOpenBrowser"
    vim.cmd([[
      function! g:MkdpOpenBrowser(url)
        if has('macunix')
          silent exec '!open ' . a:url
        else
          silent exec '!xdg-open ' . a:url
        endif
      endfunction
    ]])
  end,
  ft = { "markdown" },
  config = function() end,
}

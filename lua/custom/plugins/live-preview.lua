-- live-preview.nvim serves the current Markdown/HTML/AsciiDoc/SVG file on localhost and
-- updates the browser as you type (Mermaid, KaTeX, scroll sync). Pure Lua, no node/deno.
-- https://github.com/brianhuster/live-preview.nvim
-- See `:help livepreview` and `:checkhealth livepreview`.

vim.pack.add { 'https://github.com/brianhuster/live-preview.nvim' }

-- Defaults: http://127.0.0.1:5500, opens the system default browser.
-- require('livepreview.config').set { port = 5500, browser = 'default' }

vim.keymap.set('n', '<leader>tm', function()
  if require('livepreview').is_running() then
    vim.cmd 'LivePreview close'
  else
    vim.cmd 'LivePreview start'
  end
end, { desc = '[T]oggle [M]arkdown live preview' })

-- vim: ts=2 sts=2 sw=2 et

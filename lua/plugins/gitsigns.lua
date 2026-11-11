require('gitsigns').setup {
  signs = {
    add = { text = '+' }, ---@diagnostic disable-line: missing-fields
    change = { text = '~' }, ---@diagnostic disable-line: missing-fields
    delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
    topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
    changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
  },
  word_diff = true,
  on_attach = function(bufnr)
    local gs = require 'gitsigns'
    local function map(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc }) end

    map('n', ']c', function()
      if vim.wo.diff then return vim.cmd.normal { ']c', bang = true } end
      gs.nav_hunk 'next'
    end, 'Next hunk')
    map('n', '[c', function()
      if vim.wo.diff then return vim.cmd.normal { '[c', bang = true } end
      gs.nav_hunk 'prev'
    end, 'Prev hunk')

    map('n', '<leader>hp', gs.preview_hunk, '[H]unk [p]review')
    map('n', '<leader>hs', gs.stage_hunk, '[H]unk [s]tage')
    map('n', '<leader>hr', gs.reset_hunk, '[H]unk [r]eset')
    map('v', '<leader>hs', function() gs.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, '[H]unk [s]tage')
    map('v', '<leader>hr', function() gs.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, '[H]unk [r]eset')
    map('n', '<leader>hb', function() gs.blame_line { full = true } end, '[H]unk [b]lame')
    map('n', '<leader>hq', function() gs.setqflist 'all' end, '[H]unks to [q]uickfix')
  end,
}

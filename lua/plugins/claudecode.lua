require('claudecode').setup {
  terminal = { split_width_percentage = 0.4 },
  diff_opts = { open_in_new_tab = true, keep_terminal_focus = true },
}

local map = vim.keymap.set

map('n', '<leader>ac', '<cmd>ClaudeCode<cr>', { desc = '[A]I [c]laude toggle' })
map('n', '<leader>af', '<cmd>ClaudeCodeFocus<cr>', { desc = '[A]I [f]ocus' })
map('n', '<leader>ar', '<cmd>ClaudeCode --resume<cr>', { desc = '[A]I [r]esume session' })
map('n', '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>', { desc = '[A]I add [b]uffer' })
map('v', '<leader>as', '<cmd>ClaudeCodeSend<cr>', { desc = '[A]I [s]end selection' })
map('n', '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', { desc = '[A]I [a]ccept diff' })
map('n', '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>', { desc = '[A]I [d]eny diff' })
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'oil',
  callback = function(ev) map('n', '<leader>as', '<cmd>ClaudeCodeTreeAdd<cr>', { buffer = ev.buf, desc = '[A]I [s]end file' }) end,
})

map('n', '<leader>gd', '<cmd>DiffviewOpen<cr>', { desc = '[G]it [d]iff view vs HEAD' })
map('n', '<leader>gD', '<cmd>DiffviewClose<cr>', { desc = '[G]it [D]iff view close' })

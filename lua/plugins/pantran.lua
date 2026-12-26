local pantran = require 'pantran'

pantran.setup {
  default_engine = 'google',
  engines = {
    google = {
      default_target = 'en',
      fallback = { default_target = 'en' },
    },
  },
}

local function translate(opts)
  return function() return pantran.motion_translate(opts) end
end

local replace_en = translate { mode = 'replace' }

vim.keymap.set({ 'n', 'x' }, '<leader>tt', replace_en, { expr = true, desc = '[T]ranslate to en and replace' })
vim.keymap.set('n', '<leader>tl', function() return replace_en() .. '_' end, { expr = true, desc = '[T]ranslate [L]ine to en and replace' })
vim.keymap.set({ 'n', 'x' }, '<leader>ts', translate { mode = 'replace', target = 'es' }, { expr = true, desc = '[T]ranslate to [S]panish and replace' })
vim.keymap.set({ 'n', 'x' }, '<leader>th', translate { mode = 'hover', target = 'es' }, { expr = true, desc = '[T]ranslate to es in [H]over' })
vim.keymap.set('n', '<leader>tw', vim.cmd.Pantran, { desc = '[T]ranslate [W]indow' })

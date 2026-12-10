require('mini.cursorword').setup()
require('mini.git').setup()
require('mini.icons').setup()
require('mini.jump').setup()
require('mini.jump2d').setup()
require('mini.move').setup()
require('mini.pairs').setup()
require('mini.statusline').setup()
require('mini.surround').setup()
require('mini.tabline').setup { show_icons = false }
local clue = require 'mini.clue'
local completion = require 'mini.completion'
local diff = require 'mini.diff'
local extra = require 'mini.extra'
local hipatterns = require 'mini.hipatterns'
local pick = require 'mini.pick'
clue.setup {
  clues = {
    clue.gen_clues.builtin_completion(),
    clue.gen_clues.g(),
    clue.gen_clues.marks(),
    clue.gen_clues.registers(),
    clue.gen_clues.square_brackets(),
    clue.gen_clues.windows(),
    clue.gen_clues.z(),
  },
  triggers = {
    { mode = 'i', keys = '<c-x>' },
    { mode = 'n', keys = '<c-w>' },
    { mode = 'n', keys = '[' },
    { mode = 'n', keys = ']' },
    { mode = { 'i', 'c' }, keys = '<c-r>' },
    { mode = { 'n', 'x' }, keys = "'" },
    { mode = { 'n', 'x' }, keys = '"' },
    { mode = { 'n', 'x' }, keys = '<leader>' },
    { mode = { 'n', 'x' }, keys = '`' },
    { mode = { 'n', 'x' }, keys = 'g' },
    { mode = { 'n', 'x' }, keys = 'z' },
  },
  window = { config = { border = 'none', width = 'auto' } },
}
completion.setup()
diff.setup()
hipatterns.setup {
  highlighters = {
    fixme = { pattern = '%f[%w]()FIXME()%f[%W]', group = 'MiniHipatternsFixme' },
    hack = { pattern = '%f[%w]()HACK()%f[%W]', group = 'MiniHipatternsHack' },
    note = { pattern = '%f[%w]()NOTE()%f[%W]', group = 'MiniHipatternsNote' },
    todo = { pattern = '%f[%w]()TODO()%f[%W]', group = 'MiniHipatternsTodo' },
  },
}
pick.setup {
  source = { show = pick.default_show },
  window = {
    config = function() return { border = 'none', height = math.floor(0.5 * vim.o.lines), width = math.floor(0.7 * vim.o.columns) } end,
    prompt_caret = '',
  },
}
vim.keymap.set('n', '<leader>D', diff.toggle_overlay, { desc = 'Toggle diff overlay' })
vim.keymap.set('n', '<leader>G', extra.pickers.git_hunks, { desc = 'Pick from Git hunks' })
vim.keymap.set('n', '<leader>b', pick.builtin.buffers, { desc = 'Pick from buffers' })
vim.keymap.set('n', '<leader>e', extra.pickers.diagnostic, { desc = 'Pick from diagnostics' })
vim.keymap.set('n', '<leader>f', pick.builtin.files, { desc = 'Pick from files' })
vim.keymap.set('n', '<leader>g', pick.builtin.grep, { desc = 'Pick from pattern match' })
vim.keymap.set('n', '<leader>h', pick.builtin.help, { desc = 'Pick from help tags' })
vim.keymap.set('n', '<leader>l', pick.builtin.grep_live, { desc = 'Pick from live pattern match' })
vim.keymap.set('n', '<leader>m', extra.pickers.marks, { desc = 'Pick from marks' })
vim.keymap.set('n', '<leader>r', pick.builtin.resume, { desc = 'Resume latest picker' })
vim.keymap.set('n', '<leader>t', extra.pickers.treesitter, { desc = 'Pick from treesitter' })
vim.lsp.config('*', { capabilities = completion.get_lsp_capabilities() })

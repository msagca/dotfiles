vim.g.loaded_nvim_dir_plugin = 1
require('oil').setup {
  use_default_keymaps = false,
  view_options = { show_hidden = true },
  keymaps = {
    ['-'] = { 'actions.parent', mode = 'n', desc = 'Open parent directory' },
    ['<c-c>'] = { 'actions.close', mode = 'n', desc = 'Close file explorer' },
    ['<c-s>'] = { 'actions.select', opts = { vertical = true }, desc = 'Open file in split view' },
    ['<cr>'] = { 'actions.select', desc = 'Open file' },
    ['<leader>.'] = { 'actions.toggle_hidden', mode = 'n', desc = 'Toggle hidden files' },
    ['<leader>?'] = { 'actions.show_help', mode = 'n', desc = 'Show help' },
    ['<tab>'] = { 'actions.preview', desc = 'Preview file' },
  },
}
vim.keymap.set('n', '-', vim.cmd.Oil, { desc = 'Open file explorer' })

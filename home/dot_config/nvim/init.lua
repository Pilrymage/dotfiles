vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Keep the personal key layout in one Vimscript file shared with IdeaVim.
local mappings = vim.fn.stdpath('config') .. '/mapping.vim'
if vim.fn.filereadable(mappings) == 1 then
  vim.cmd('source ' .. vim.fn.fnameescape(mappings))
end

-- VSCode Neovim only needs the shared mappings.
if vim.g.vscode then
  return
end

vim.opt.number = true
vim.opt.mouse = 'a'
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = 'yes'
vim.opt.termguicolors = true
vim.opt.clipboard = 'unnamedplus'

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight text after yanking',
  callback = function()
    vim.highlight.on_yank()
  end,
})

local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    '--branch=stable',
    'https://github.com/folke/lazy.nvim.git',
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.notify('Unable to install lazy.nvim; continuing without plugins', vim.log.levels.WARN)
    return
  end
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  spec = { { import = 'plugins' } },
  checker = { enabled = false },
  change_detection = { notify = false },
})

local o = vim.opt

vim.g.mapleader = ' '
vim.g.autoformat = false -- LazyVim: never format on save

-- Diagnostic icons, also used by lualine, snacks and custom diagnostic config
vim.g.signs = {
  error = ' ',
  warn = ' ',
  info = ' ',
  hint = ' ',
  debug = ' ',
  trace = ' ',
}

-- Behavior
o.hidden = true
o.matchpairs = { '(:)', '{:}', '[:]', '<:>' }
o.clipboard = 'unnamedplus'
o.winborder = 'none'
o.cmdheight = 1
o.foldcolumn = '1'
o.scrolloff = 5
o.signcolumn = 'yes:2'
o.pumheight = 15
o.listchars = {
  tab = '· ',
  eol = '~',
}
o.fillchars = {
  eob = ' ',
  stl = ' ',
  stlnc = ' ',
  diff = ' ',
  fold = ' ',
  foldopen = '',
  foldclose = '',
  foldsep = ' ',
}

-- Wrapping
o.wrap = true
o.breakindent = true
o.showbreak = '››› '

-- Folding
o.foldlevelstart = 99
o.foldenable = true

-- Indentation
o.autoindent = true
o.softtabstop = 2

-- Cursor
o.cursorlineopt = { 'both' }
o.guicursor = { 'a:blinkwait700-blinkoff750-blinkon250', 'i:ver20', 'r-o:hor20', 'v:block' }

-- Window title
o.title = true
o.titlestring = (' %s'):format(vim.fn.expand '%:p:h:t')

-- Performance
o.timeoutlen = 400
o.updatetime = 0
o.swapfile = false

-- keep cursor movement instant (no smooth-scroll animation)
o.smoothscroll = false

vim.filetype.add {
  extension = {
    czrc = 'json',
    zimrc = 'zsh',
    mdx = 'mdx',
  },
  pattern = {
    ['[jt]sconfig.json'] = 'jsonc',
    ['%.env%..*'] = 'sh',
  },
}

if os.getenv 'TERM_PROGRAM' == 'WezTerm' then
  vim.cmd [[let &t_Cs = "\e[60m"]] -- enable undercurl in wezterm
  vim.cmd [[let &t_Ce = "\e[24m"]] -- disable undercurl in wezterm
end

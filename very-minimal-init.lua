vim.g.loaded_node_provider    = 0
vim.g.loaded_perl_provider    = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider    = 0

vim.g.netrw_liststyle    = 3
vim.g.netrw_banner       = 0
vim.g.netrw_winsize      = 18
vim.g.netrw_browse_split = 0

vim.opt.completeopt   = "menuone,popup,noselect"
vim.opt.confirm       = true
vim.opt.cursorline    = true
vim.opt.cursorlineopt = "line"
vim.opt.expandtab     = true
vim.opt.fillchars     = { eob = " " }
vim.opt.mouse         = "a"
vim.opt.number        = true
vim.opt.scrolloff     = 8
vim.opt.shiftwidth    = 2
vim.opt.showfulltag   = true
vim.opt.signcolumn    = "yes"
vim.opt.smartcase     = true
vim.opt.smartindent   = true
vim.opt.softtabstop   = 2
vim.opt.swapfile      = false
vim.opt.tabstop       = 2
vim.opt.undofile      = true
vim.opt.virtualedit   = "block"
vim.opt.winborder     = "single"
vim.opt.wrap          = false
vim.opt.writebackup   = false
vim.opt.termguicolors = true
vim.opt.pumborder     = "single"
vim.opt.background    = "dark"
vim.opt.colorcolumn   = { 81 }
vim.opt.laststatus    = 3
vim.opt.showtabline   = 2
vim.opt.statusline    = " %f%=%l:%v "
vim.opt.tabline       = " <%=0x07F3%=> "

local opts = { noremap = true, silent = true }

vim.keymap.set("i", "df", "<C-c>", opts)
vim.keymap.set("t", "df", "<C-\\><C-n>", opts)

vim.keymap.set("n", "<M-k>", "<CMD> wincmd k <CR>", opts)
vim.keymap.set("n", "<M-j>", "<CMD> wincmd j <CR>", opts)
vim.keymap.set("n", "<M-l>", "<CMD> wincmd l <CR>", opts)
vim.keymap.set("n", "<M-h>", "<CMD> wincmd h <CR>", opts)

vim.keymap.set(
  "n", "<M-S-k>", "<CMD> horizontal resize +1 | set cmdheight=1 <CR>", opts
)
vim.keymap.set(
  "n", "<M-S-j>", "<CMD> horizontal resize -1 | set cmdheight=1 <CR>", opts
)
vim.keymap.set(
  "n", "<M-S-l>", "<CMD> vertical resize +1 | set cmdheight=1 <CR>", opts
)
vim.keymap.set(
  "n", "<M-S-h>", "<CMD> vertical resize -1 | set cmdheight=1 <CR>", opts
)

vim.keymap.set({ "n", "i", "t" }, "<M-n>", "<CMD> bnext <CR>", opts)
vim.keymap.set({ "n", "i", "t" }, "<M-p>", "<CMD> bprevious <CR>", opts)
vim.keymap.set({ "n", "i", "t" }, "<M-S-n>", "<CMD> tabnext <CR>", opts)
vim.keymap.set({ "n", "i", "t" }, "<M-S-p>", "<CMD> tabprevious <CR>", opts)

vim.keymap.set("n", "grdl", vim.lsp.buf.declaration, opts)
vim.keymap.set("n", "grdn", vim.lsp.buf.definition, opts)
vim.keymap.set("n", "grtd", vim.lsp.buf.type_definition, opts)
vim.keymap.set("n", "grsh", vim.lsp.buf.signature_help, opts)
vim.keymap.set("n", "grrn", vim.lsp.buf.rename, opts)
vim.keymap.set("n", "grca", vim.lsp.buf.code_action, opts)

vim.keymap.set("n", "<C-u>", "<C-u>zz", opts)
vim.keymap.set("n", "<C-d>", "<C-d>zz", opts)
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", opts)

vim.keymap.set("n", "<M-c>", "<CMD> nohl <CR>", opts)

vim.cmd("colorscheme retrobox")

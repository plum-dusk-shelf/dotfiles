call plug#begin()

Plug 'ellisonleao/gruvbox.nvim' Plug 'https://github.com/vim-airline/vim-airline' Plug 'https://github.com/preservim/nerdtree' Plug 'iamcco/markdown-preview.nvim', { 'do': { -> mkdp#util#install() }, 'for': ['markdown', 'vim-plug']}call plug#end()

set smarttab
set autoindent
set noswapfile
let g:python3_host_prog = 'C:\Users\simafrus\AppData\Local\Programs\Python\Python313\'

set background=light " or light if you want light mode
colorscheme gruvbox

nnoremap <C-n> :NERDTree<CR>
nnoremap <C-t> :NERDTreeToggle<CR>
nnoremap <C-f> :NERDTreeFind<CR>

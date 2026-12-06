" Minimal fallback config for machines without Neovim (servers, etc).
" No plugins or themes: my real setup lives in ~/.config/nvim.

set nocompatible
syntax enable
filetype plugin indent on
set encoding=utf-8
let mapleader = ","

" =================================== General ==================================

set autowrite
set backspace=indent,eol,start
set hidden
set history=100
set lazyredraw
set nobackup

" Search
set hlsearch
set ignorecase smartcase
set incsearch
set wildmenu
nnoremap <CR> :nohlsearch<CR>

" =================================== Visual ===================================

set cursorline
set number
set showcmd

" Status Line
set laststatus=2
set statusline=\ %F\ %m

" =================================== Editing ==================================

" Line Wrapping
set linebreak
set wrap

" Indentation
set autoindent
set expandtab
set listchars=eol:¬
set shiftwidth=2
set smartindent
set softtabstop=2

nnoremap <leader>l :set list!<CR>

" ================================= Navigation =================================

set scrolloff=3

" Force hjkl
noremap <Up> <nop>
noremap <Left> <nop>
noremap <Down> <nop>
noremap <Right> <nop>
inoremap <Up> <nop>
inoremap <Left> <nop>
inoremap <Down> <nop>
inoremap <Right> <nop>

" Create splits with hjkl
nnoremap <leader>swk :topleft new<CR>
nnoremap <leader>swl :botright vnew<CR>
nnoremap <leader>swj :botright new<CR>
nnoremap <leader>swh :topleft vnew<CR>

nnoremap <leader>sbk :leftabove new<CR>
nnoremap <leader>sbl :rightbelow vnew<CR>
nnoremap <leader>sbj :rightbelow new<CR>
nnoremap <leader>sbh :leftabove vnew<CR>

" Move around splits with <[ctrl] + hjkl>
nnoremap <c-k> <c-w>k
nnoremap <c-h> <c-w>h
nnoremap <c-j> <c-w>j
nnoremap <c-l> <c-w>l

" =============================== Miscellaneous ================================

" Prevent Ex mode
nnoremap Q <nop>

augroup miscellaneous
  autocmd!

  " Jump to last cursor position
  autocmd BufReadPost *
    \ if line("'\"") > 1 && line("'\"") <= line("$") |
    \   exe "normal! g`\"" |
    \ endif
augroup END

" Tab completes words, or indents at the start of a line
function! InsertTabWrapper()
    let col = col('.') - 1
    if !col || getline('.')[col - 1] !~ '\k'
        return "\<tab>"
    else
        return "\<c-p>"
    endif
endfunction
inoremap <expr> <tab> InsertTabWrapper()
inoremap <s-tab> <c-n>

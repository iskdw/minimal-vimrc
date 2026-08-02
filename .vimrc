" Minimal Vim configuration.
" No plugins and no external dependencies.
set nocompatible
set encoding=utf-8
filetype plugin indent on
syntax enable

" Interface
set number
set cursorline
set showcmd
set showmode
set ruler
set laststatus=2
set wildmenu
set wildmode=longest:full,full
set scrolloff=5
set sidescrolloff=5
set numberwidth=4
set signcolumn=yes
set shortmess+=I
set confirm

" Search
set incsearch
set hlsearch
set ignorecase
set smartcase
set wrapscan

" Editing
set backspace=indent,eol,start
set history=200
set undolevels=500
set hidden
set noerrorbells
set visualbell
set t_vb=
set timeoutlen=500
set completeopt=menuone,noinsert,noselect
set pumheight=10

" Indentation
set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab
set autoindent
set smartindent
set breakindent
set linebreak
set wrap
set textwidth=88
set colorcolumn=88
set formatoptions=tcqj
set list
set listchars=tab:>-,trail:.,extends:>,precedes:<

" Splits
set splitbelow
set splitright
set equalalways

" Files
set nobackup
set nowritebackup
set noswapfile

" Status line
set statusline=%f%h%m%r%=%l:%c

" Leader mappings
let mapleader = " "
nnoremap <leader>w :write<CR>
nnoremap <leader>q :quit<CR>
nnoremap <leader>h :nohlsearch<CR>

" Keep search results centered.
nnoremap n nzzzv
nnoremap N Nzzzv

" Move through wrapped lines without skipping.
nnoremap j gj
nnoremap k gk

" Filetype-specific indentation.
augroup vimrc_indentation
  autocmd!
  autocmd FileType python setlocal shiftwidth=4 softtabstop=4 expandtab
  autocmd FileType yaml setlocal shiftwidth=2 softtabstop=2 expandtab
  autocmd FileType make setlocal noexpandtab
augroup END

" Fall back quietly when the terminal has no color scheme support.
silent! colorscheme desert
silent! set background=dark

" SPDX-License-Identifier: CC0-1.0

" Faster update time (default: 4000 ms)
set updatetime=100

" Theme
syntax on
colorscheme builder-dark-cold

" Editor
set cursorline
set hlsearch
set number
set scrolloff=2
set signcolumn=auto

" Indentation
filetype plugin indent on " show existing tab with 4 spaces width
set expandtab " convert tabs to spaces
set shiftwidth=4 " on pressing tab, insert 4 spaces
set tabstop=4 " when indenting with '>', use 4 spaces width

" Plugins
call plug#begin('~/.vim/autoload')
Plug 'preservim/nerdtree' " filesystem explorer
Plug 'rust-lang/rust.vim' " rust syntax
Plug 'tpope/vim-fugitive' " git statusline
Plug 'airblade/vim-gitgutter' " live line changes
call plug#end()

" Statusline
"   %f filename
"   %m modified
"   %= right aligned
"   %y filetype
"   %l line
"   %L Lines
"   %p%% percentage through file
"   %c column
set laststatus=2 " 2: always on
set statusline=
if has("autocmd")
  if !exists("autocommands_loaded")
    let autocommands_loaded=1
    " on BufEnter event check for git branch then set statusline
    au BufEnter * if !empty(FugitiveGitDir()) |
      \ set statusline+=\ [%{fugitive#Head()}] |
      \ endif |
      \ set statusline+=\ %f |
      \ set statusline+=%m |
      \ set statusline+=%= | 
      \ set statusline+=%#CursorColumn# |
      \ set statusline+=\ %y |
      \ set statusline+=\ %{&fileencoding?&fileencoding:&encoding} |
      \ set statusline+=\[%{&fileformat}\] |
      \ set statusline+=\ Ln |
      \ set statusline+=\ %2l/%L |
      \ set statusline+=\ [%2p%%\], |
      \ set statusline+=\ Col |
      \ set statusline+=\ %2c |
      \ set statusline+=\ 
    
    " on BufLeave event unset statusline
    au BufLeave * set statusline=
  endif
endif

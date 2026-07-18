" Personal key layout shared by Neovim and IdeaVim.

set scrolloff=5
set incsearch
set ignorecase
set smartcase

" Use Q for formatting instead of Ex mode.
noremap Q gq

" Colemak-style movement.
nnoremap u k
vnoremap u k
nnoremap e j
vnoremap e j
nnoremap n h
vnoremap n h
nnoremap i l
vnoremap i l

" Move several lines.
nnoremap U 5k
vnoremap U 5k
nnoremap E 5j
vnoremap E 5j

" Move within a line.
nnoremap N 0
vnoremap N 0
nnoremap I $
vnoremap I $

" Move by words.
nnoremap m e
vnoremap m e
nnoremap M E
vnoremap M E
nnoremap h b
vnoremap h b
nnoremap H B
vnoremap H B

" Edit and switch modes.
nnoremap ; :
nnoremap ` ~
nnoremap j u
nnoremap l i
nnoremap L I

" Search.
nnoremap k n
nnoremap K N

" Emacs-style movement and editing in Insert mode.
inoremap <C-p> <C-o>k
inoremap <C-n> <C-o>j
inoremap <C-f> <Right>
inoremap <C-b> <Left>
inoremap <C-a> <C-o>0
inoremap <C-e> <C-o>$
inoremap <M-f> <C-o>w
inoremap <M-b> <C-o>b
inoremap <C-d> <Delete>
inoremap <M-d> <C-o>dw
inoremap <M-Backspace> <C-o>db
inoremap <C-k> <C-o>d$
inoremap <C-y> <C-o>p
inoremap <C-t> <C-o>xp
inoremap <C-u> <Nop>

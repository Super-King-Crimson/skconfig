let SessionLoad = 1
let s:so_save = &g:so | let s:siso_save = &g:siso | setg so=0 siso=0 | setl so=-1 siso=-1
let v:this_session=expand("<sfile>:p")
doautoall SessionLoadPre
silent only
silent tabonly
cd ~/Documents/notes/session-reports
if expand('%') == '' && !&modified && line('$') <= 1 && getline(1) == ''
  let s:wipebuf = bufnr('%')
endif
let s:shortmess_save = &shortmess
set shortmess+=aoO
badd +38 brashton/tomb-of-the-burning-king/dec06_2026.md
badd +6 brashton/tomb-of-the-burning-king/nov29_2026.md
badd +1 ~/Documents/notes/session-reports/
argglobal
%argdel
$argadd ~/Documents/notes/session-reports/
edit brashton/tomb-of-the-burning-king/dec06_2026.md
argglobal
balt brashton/tomb-of-the-burning-king/nov29_2026.md
setlocal foldmethod=manual
setlocal foldexpr=v:lua.vim.treesitter.foldexpr()
setlocal foldmarker={{{,}}}
setlocal foldignore=#
setlocal foldlevel=99
setlocal foldminlines=1
setlocal foldnestmax=20
setlocal foldenable
silent! normal! zE
sil! 2,4fold
sil! 1,4fold
sil! 7,12fold
sil! 6,12fold
sil! 15,17fold
sil! 14,17fold
sil! 22,23fold
sil! 28,30fold
sil! 31,35fold
sil! 36,37fold
sil! 25,38fold
sil! 21,38fold
sil! 20,38fold
sil! 19,38fold
sil! 40,43fold
let &fdl = &fdl
let s:l = 38 - ((26 * winheight(0) + 16) / 32)
if s:l < 1 | let s:l = 1 | endif
keepjumps exe s:l
normal! zt
keepjumps 38
normal! 049|
tabnext 1
if exists('s:wipebuf') && len(win_findbuf(s:wipebuf)) == 0 && getbufvar(s:wipebuf, '&buftype') isnot# 'terminal'
  silent exe 'bwipe ' . s:wipebuf
endif
unlet! s:wipebuf
set winheight=1 winwidth=20
let &shortmess = s:shortmess_save
let s:sx = expand("<sfile>:p:r")."x.vim"
if filereadable(s:sx)
  exe "source " . fnameescape(s:sx)
endif
let &g:so = s:so_save | let &g:siso = s:siso_save
set hlsearch
doautoall SessionLoadPost
unlet SessionLoad
" vim: set ft=vim :

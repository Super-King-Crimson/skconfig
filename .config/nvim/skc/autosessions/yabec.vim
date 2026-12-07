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
badd +1 README.md
badd +56 brashton/tomb-of-the-burning-king/nov29_2026.md
badd +1 ~/Documents/notes/session-reports/
badd +1 brashton/tomb-of-the-burning-king/2025-10-15.md
badd +1 brashton/tomb-of-the-burning-king/2025-10-07.md
badd +1 brashton/shambasilica/aug20_2026.md
badd +1 brashton/misc/jul31_2026.md
badd +1 brashton/misc/aug6_2026.md
badd +2 brashton/caves-of-chaos/sep5_2026.md
badd +1 brashton/old-fort/2025-07-19.md
badd +1 brashton/shambasilica/aug15_2026.md
badd +1 brashton/tomb-of-the-burning-king/2025-09-24.webp
badd +1 brashton/tomb-of-the-burning-king/Mordred_Session_Report_Y2-W1-D5_11-29-2026.txt
argglobal
%argdel
$argadd ~/Documents/notes/session-reports/
edit brashton/tomb-of-the-burning-king/nov29_2026.md
argglobal
balt brashton/tomb-of-the-burning-king/Mordred_Session_Report_Y2-W1-D5_11-29-2026.txt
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
sil! 7,11fold
sil! 6,11fold
sil! 14,16fold
sil! 13,16fold
sil! 25,28fold
sil! 35,36fold
sil! 32,39fold
sil! 20,40fold
sil! 19,40fold
sil! 42,43fold
sil! 18,43fold
sil! 46,48fold
sil! 51,52fold
sil! 50,52fold
sil! 55,56fold
sil! 54,56fold
sil! 45,56fold
let &fdl = &fdl
let s:l = 56 - ((28 * winheight(0) + 16) / 32)
if s:l < 1 | let s:l = 1 | endif
keepjumps exe s:l
normal! zt
keepjumps 56
normal! 021|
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
nohlsearch
doautoall SessionLoadPost
unlet SessionLoad
" vim: set ft=vim :

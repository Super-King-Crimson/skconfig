let SessionLoad = 1
let s:so_save = &g:so | let s:siso_save = &g:siso | setg so=0 siso=0 | setl so=-1 siso=-1
let v:this_session=expand("<sfile>:p")
doautoall SessionLoadPre
silent only
silent tabonly
cd ~/src/rbx-playground
if expand('%') == '' && !&modified && line('$') <= 1 && getline(1) == ''
  let s:wipebuf = bufnr('%')
endif
let s:shortmess_save = &shortmess
set shortmess+=aoO
badd +19 README.md
badd +1 ~/.config/nvim/init.lua
badd +17 ~/.config/nvim/lsp/luau-lsp.lua
badd +1 ~/.bashrc
badd +28 brojo.sh
badd +2 ~/.config/nvim/lua/skc/keymaps/insert_mode.lua
badd +1 ~/.config/nvim/lua/skc/keymaps/macro.lua
badd +1 ~/.config/nvim/lua/skc/keymaps/movement.lua
badd +1 ~/.config/nvim/lua/skc/keymaps/tabs.lua
badd +1 brojo.conf
badd +1 ~/src
badd +1 ~/src/docs/roblox/globalTypes.d.luau
badd +1 src/client/Client.client.luau
badd +1 default.project.json
badd +8 assets/Music.model.json
badd +1 ~/src/rbx-playground/src/shared/uh.luau
badd +37 extract.luau
badd +1 .luaurc
badd +1 ~/.config/nvim/after/ftplugin/make.lua
badd +3 .gitignore
badd +92 StarterPlayerScripts/README.md
badd +1 StarterPlayerScripts/BubbleChat.client.luau
badd +130 ~/src/rbx-playground/StarterPlayerScripts/PlayerModule/CameraModule/init.luau
badd +1 ~/src/rbx-playground/StarterPlayerScripts/PlayerModule/init.luau
badd +1 ~/src/rbx-playground/StarterPlayerScripts/PlayerScriptsLoader.client.luau
badd +17 ~/src/python/rutger_api.py
argglobal
%argdel
$argadd ~/src
set stal=2
tabnew +setlocal\ bufhidden=wipe
tabnew +setlocal\ bufhidden=wipe
tabrewind
edit default.project.json
argglobal
balt README.md
setlocal foldmethod=manual
setlocal foldexpr=v:lua.vim.treesitter.foldexpr()
setlocal foldmarker={{{,}}}
setlocal foldignore=#
setlocal foldlevel=99
setlocal foldminlines=1
setlocal foldnestmax=20
setlocal foldenable
silent! normal! zE
sil! 6,7fold
sil! 5,8fold
sil! 10,11fold
sil! 14,15fold
sil! 13,16fold
sil! 19,20fold
sil! 26,29fold
sil! 32,35fold
sil! 37,40fold
sil! 24,41fold
sil! 22,42fold
sil! 18,43fold
sil! 46,47fold
sil! 45,48fold
sil! 3,49fold
sil! 1,50fold
let &fdl = &fdl
let s:l = 12 - ((11 * winheight(0) + 15) / 31)
if s:l < 1 | let s:l = 1 | endif
keepjumps exe s:l
normal! zt
keepjumps 12
normal! 0
tabnext
edit ~/src/rbx-playground/StarterPlayerScripts/PlayerModule/CameraModule/init.luau
argglobal
balt ~/src/python/rutger_api.py
setlocal foldmethod=manual
setlocal foldexpr=v:lua.vim.treesitter.foldexpr()
setlocal foldmarker={{{,}}}
setlocal foldignore=#
setlocal foldlevel=99
setlocal foldminlines=1
setlocal foldnestmax=20
setlocal foldenable
silent! normal! zE
sil! 2,13fold
sil! 22,33fold
sil! 37,45fold
sil! 84,85fold
sil! 90,100fold
sil! 110,129fold
sil! 132,141fold
sil! 145,147fold
sil! 162,163fold
sil! 167,168fold
sil! 172,173fold
sil! 171,174fold
sil! 184,185fold
sil! 183,186fold
sil! 196,197fold
sil! 195,198fold
sil! 202,203fold
sil! 201,204fold
sil! 206,207fold
sil! 209,210fold
sil! 144,213fold
sil! 220,221fold
sil! 225,227fold
sil! 228,230fold
sil! 233,235fold
sil! 216,238fold
sil! 243,244fold
sil! 245,246fold
sil! 247,249fold
sil! 257,258fold
sil! 256,260fold
sil! 273,274fold
sil! 271,275fold
sil! 283,284fold
sil! 290,291fold
sil! 292,293fold
sil! 288,294fold
sil! 302,303fold
sil! 300,304fold
sil! 308,309fold
sil! 307,310fold
sil! 305,312fold
sil! 280,316fold
sil! 241,317fold
sil! 322,323fold
sil! 320,333fold
sil! 346,348fold
sil! 345,350fold
sil! 351,352fold
sil! 353,357fold
sil! 358,359fold
sil! 360,361fold
sil! 366,367fold
sil! 368,369fold
sil! 373,374fold
sil! 378,379fold
sil! 380,381fold
sil! 382,384fold
sil! 372,385fold
sil! 390,391fold
sil! 392,393fold
sil! 389,394fold
sil! 399,401fold
sil! 405,406fold
sil! 404,407fold
sil! 409,410fold
sil! 408,411fold
sil! 402,412fold
sil! 418,419fold
sil! 417,423fold
sil! 424,425fold
sil! 415,426fold
sil! 427,432fold
sil! 435,440fold
sil! 336,441fold
sil! 449,450fold
sil! 453,454fold
sil! 445,457fold
sil! 462,463fold
sil! 461,464fold
sil! 460,468fold
sil! 476,477fold
sil! 480,481fold
sil! 484,485fold
sil! 488,489fold
sil! 472,493fold
sil! 502,503fold
sil! 506,507fold
sil! 500,508fold
sil! 509,511fold
sil! 512,513fold
sil! 497,515fold
sil! 517,519fold
sil! 520,522fold
sil! 524,525fold
sil! 523,526fold
sil! 529,534fold
sil! 496,535fold
sil! 539,540fold
sil! 538,541fold
sil! 544,545fold
sil! 548,552fold
sil! 560,561fold
sil! 570,571fold
sil! 574,575fold
sil! 555,576fold
sil! 554,577fold
sil! 581,582fold
sil! 580,583fold
sil! 587,588fold
sil! 586,589fold
sil! 596,597fold
sil! 599,600fold
sil! 595,601fold
sil! 593,602fold
sil! 604,605fold
sil! 607,608fold
sil! 603,609fold
sil! 592,610fold
sil! 615,617fold
sil! 613,618fold
sil! 625,627fold
sil! 622,628fold
sil! 621,629fold
let &fdl = &fdl
554
sil! normal! zo
555
sil! normal! zo
let s:l = 565 - ((15 * winheight(0) + 15) / 31)
if s:l < 1 | let s:l = 1 | endif
keepjumps exe s:l
normal! zt
keepjumps 565
normal! 056|
tabnext
edit StarterPlayerScripts/README.md
argglobal
setlocal foldmethod=manual
setlocal foldexpr=v:lua.vim.treesitter.foldexpr()
setlocal foldmarker={{{,}}}
setlocal foldignore=#
setlocal foldlevel=8
setlocal foldminlines=1
setlocal foldnestmax=20
setlocal foldenable
silent! normal! zE
sil! 5,8fold
sil! 2,8fold
sil! 1,8fold
sil! 11,12fold
sil! 10,12fold
sil! 14,15fold
sil! 18,19fold
sil! 21,23fold
sil! 25,29fold
sil! 17,29fold
sil! 32,35fold
sil! 37,40fold
sil! 44,56fold
sil! 43,56fold
sil! 59,68fold
sil! 58,68fold
sil! 42,68fold
sil! 70,79fold
sil! 82,83fold
sil! 86,87fold
sil! 85,87fold
sil! 90,94fold
sil! 89,94fold
sil! 97,100fold
sil! 96,100fold
sil! 103,106fold
sil! 102,106fold
sil! 108,109fold
sil! 112,113fold
sil! 111,113fold
sil! 116,117fold
sil! 115,117fold
sil! 127,129fold
sil! 131,133fold
sil! 125,134fold
sil! 123,135fold
sil! 121,137fold
sil! 143,149fold
sil! 120,149fold
sil! 119,149fold
sil! 151,152fold
sil! 154,155fold
sil! 159,161fold
sil! 158,162fold
sil! 157,162fold
sil! 164,165fold
sil! 167,168fold
sil! 81,174fold
sil! 31,174fold
let &fdl = &fdl
let s:l = 92 - ((10 * winheight(0) + 15) / 31)
if s:l < 1 | let s:l = 1 | endif
keepjumps exe s:l
normal! zt
keepjumps 92
normal! 0146|
tabnext 3
set stal=1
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

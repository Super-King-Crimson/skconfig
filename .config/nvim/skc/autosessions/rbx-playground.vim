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
badd +12 default.project.json
badd +8 assets/Music.model.json
badd +1 ~/src/rbx-playground/src/shared/uh.luau
badd +37 extract.luau
badd +1 .luaurc
badd +1 ~/.config/nvim/after/ftplugin/make.lua
badd +3 .gitignore
badd +240 StarterPlayerScripts/README.md
badd +1 StarterPlayerScripts/BubbleChat.client.luau
badd +166 ~/src/rbx-playground/StarterPlayerScripts/PlayerModule/CameraModule/init.luau
badd +1 ~/src/rbx-playground/StarterPlayerScripts/PlayerModule/init.luau
badd +1 ~/src/rbx-playground/StarterPlayerScripts/PlayerScriptsLoader.client.luau
badd +17 ~/src/python/rutger_api.py
badd +67 ~/Documents/notes/session-reports/brashton/tomb-of-the-burning-king/dec06_2026.md
badd +301 ~/src/rbx-playground/StarterPlayerScripts/PlayerModule/CameraModule/CameraUtils.luau
badd +1 ~/src/rbx-playground/StarterPlayerScripts/PlayerModule/CameraModule/ClassicCamera.luau
badd +1 ~/src/rbx-playground/StarterPlayerScripts/PlayerModule/CameraModule/Invisicam.luau
badd +1 ~/src/rbx-playground/StarterPlayerScripts/PlayerModule/CameraModule/OrbitalCamera.luau
badd +73 ~/src/rbx-playground/StarterPlayerScripts/PlayerModule/CameraModule/CameraInput.luau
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
sil! 6,8fold
sil! 5,9fold
sil! 10,12fold
sil! 14,16fold
sil! 13,17fold
sil! 19,21fold
sil! 26,30fold
sil! 32,36fold
sil! 37,41fold
sil! 24,42fold
sil! 22,43fold
sil! 18,44fold
sil! 46,48fold
sil! 45,49fold
sil! 3,50fold
sil! 1,51fold
let &fdl = &fdl
let s:l = 12 - ((11 * winheight(0) + 14) / 29)
if s:l < 1 | let s:l = 1 | endif
keepjumps exe s:l
normal! zt
keepjumps 12
normal! 0
tabnext
edit StarterPlayerScripts/README.md
argglobal
balt ~/Documents/notes/session-reports/brashton/tomb-of-the-burning-king/dec06_2026.md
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
sil! 10,11fold
sil! 1,11fold
sil! 14,15fold
sil! 13,15fold
sil! 17,18fold
sil! 21,22fold
sil! 24,26fold
sil! 28,32fold
sil! 20,32fold
sil! 35,39fold
sil! 41,44fold
sil! 48,62fold
sil! 47,62fold
sil! 65,76fold
sil! 64,76fold
sil! 46,76fold
sil! 78,87fold
sil! 90,91fold
sil! 94,95fold
sil! 93,95fold
sil! 98,102fold
sil! 97,102fold
sil! 105,108fold
sil! 104,108fold
sil! 111,114fold
sil! 110,114fold
sil! 116,117fold
sil! 120,121fold
sil! 119,121fold
sil! 124,125fold
sil! 123,125fold
sil! 131,143fold
sil! 129,145fold
sil! 151,157fold
sil! 128,157fold
sil! 127,157fold
sil! 159,160fold
sil! 162,163fold
sil! 167,170fold
sil! 166,174fold
sil! 165,174fold
sil! 176,177fold
sil! 179,180fold
sil! 183,184fold
sil! 182,184fold
sil! 186,187fold
sil! 190,192fold
sil! 189,192fold
sil! 89,192fold
sil! 34,192fold
sil! 198,199fold
sil! 208,212fold
sil! 214,216fold
sil! 205,217fold
sil! 200,220fold
sil! 224,229fold
sil! 223,229fold
sil! 231,232fold
sil! 234,235fold
sil! 197,235fold
sil! 241,243fold
sil! 240,244fold
sil! 238,244fold
sil! 246,247fold
sil! 250,251fold
sil! 249,251fold
sil! 253,254fold
sil! 256,257fold
sil! 259,260fold
sil! 262,263fold
sil! 268,270fold
sil! 266,271fold
sil! 272,283fold
sil! 265,283fold
sil! 286,288fold
sil! 285,288fold
sil! 291,293fold
sil! 290,293fold
sil! 295,296fold
sil! 298,299fold
sil! 301,302fold
sil! 305,306fold
sil! 304,306fold
sil! 309,310fold
sil! 313,316fold
sil! 311,317fold
sil! 308,317fold
sil! 323,324fold
sil! 320,324fold
sil! 320,325fold
sil! 319,325fold
sil! 330,332fold
sil! 328,332fold
sil! 327,332fold
sil! 335,336fold
sil! 334,336fold
sil! 339,340fold
sil! 338,340fold
sil! 343,344fold
sil! 342,344fold
sil! 347,349fold
sil! 346,349fold
sil! 237,349fold
sil! 194,349fold
sil! 352,354fold
sil! 351,354fold
let &fdl = &fdl
let s:l = 240 - ((14 * winheight(0) + 14) / 29)
if s:l < 1 | let s:l = 1 | endif
keepjumps exe s:l
normal! zt
keepjumps 240
normal! 07|
tabnext
edit ~/src/rbx-playground/StarterPlayerScripts/PlayerModule/CameraModule/CameraInput.luau
argglobal
balt ~/src/rbx-playground/StarterPlayerScripts/PlayerModule/CameraModule/CameraUtils.luau
setlocal foldmethod=manual
setlocal foldexpr=v:lua.vim.treesitter.foldexpr()
setlocal foldmarker={{{,}}}
setlocal foldignore=#
setlocal foldlevel=99
setlocal foldminlines=1
setlocal foldnestmax=20
setlocal foldenable
silent! normal! zE
sil! 47,48fold
sil! 46,49fold
sil! 53,54fold
sil! 52,55fold
sil! 39,56fold
sil! 63,71fold
sil! 59,72fold
sil! 80,81fold
sil! 87,89fold
sil! 77,100fold
sil! 109,110fold
sil! 113,114fold
sil! 103,124fold
sil! 133,134fold
sil! 137,138fold
sil! 141,142fold
sil! 146,149fold
sil! 151,155fold
sil! 157,161fold
sil! 163,165fold
sil! 172,174fold
sil! 177,178fold
sil! 175,179fold
sil! 183,186fold
sil! 187,188fold
sil! 182,189fold
sil! 198,200fold
sil! 201,202fold
sil! 209,210fold
sil! 192,220fold
sil! 223,227fold
sil! 231,234fold
sil! 238,239fold
sil! 240,241fold
sil! 237,243fold
sil! 246,248fold
sil! 251,253fold
sil! 256,257fold
sil! 261,262fold
sil! 260,263fold
sil! 267,268fold
sil! 266,269fold
sil! 273,277fold
sil! 280,281fold
sil! 282,283fold
sil! 279,284fold
sil! 278,285fold
sil! 272,288fold
sil! 302,307fold
sil! 310,311fold
sil! 298,315fold
sil! 323,324fold
sil! 328,330fold
sil! 318,334fold
sil! 342,343fold
sil! 348,349fold
sil! 350,351fold
sil! 347,352fold
sil! 358,359fold
sil! 357,360fold
sil! 365,367fold
sil! 364,368fold
sil! 375,376fold
sil! 372,379fold
sil! 380,381fold
sil! 337,382fold
sil! 385,389fold
sil! 291,390fold
sil! 394,397fold
sil! 393,398fold
sil! 402,404fold
sil! 405,406fold
sil! 401,407fold
sil! 411,413fold
sil! 414,415fold
sil! 410,416fold
sil! 420,422fold
sil! 423,424fold
sil! 419,425fold
sil! 431,432fold
sil! 440,445fold
sil! 449,455fold
sil! 448,456fold
sil! 459,467fold
sil! 471,475fold
sil! 470,476fold
sil! 479,483fold
sil! 439,491fold
sil! 494,495fold
sil! 502,503fold
sil! 506,507fold
sil! 492,509fold
sil! 430,510fold
sil! 513,514fold
sil! 517,524fold
sil! 529,530fold
sil! 230,531fold
sil! 129,532fold
sil! 541,542fold
sil! 545,546fold
sil! 549,550fold
sil! 553,554fold
sil! 562,563fold
sil! 570,571fold
sil! 574,575fold
sil! 578,580fold
sil! 585,586fold
sil! 583,587fold
sil! 561,588fold
sil! 592,593fold
sil! 597,599fold
sil! 602,604fold
sil! 591,605fold
sil! 536,606fold
let &fdl = &fdl
let s:l = 73 - ((14 * winheight(0) + 14) / 29)
if s:l < 1 | let s:l = 1 | endif
keepjumps exe s:l
normal! zt
keepjumps 73
normal! 0
tabnext 2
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

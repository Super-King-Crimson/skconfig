let SessionLoad = 1
let s:so_save = &g:so | let s:siso_save = &g:siso | setg so=0 siso=0 | setl so=-1 siso=-1
let v:this_session=expand("<sfile>:p")
doautoall SessionLoadPre
silent only
silent tabonly
cd ~/.config/nvim
if expand('%') == '' && !&modified && line('$') <= 1 && getline(1) == ''
  let s:wipebuf = bufnr('%')
endif
let s:shortmess_save = &shortmess
set shortmess+=aoO
badd +5 init.lua
badd +1 ~/.bashrc
badd +93 lua/skc/plugins/idestuff.lua
badd +30 lua/skc/plugins/nvimnotify.lua
badd +6 lua/skc/plugins/mini.lua
badd +1 lua/skc/plugins/lualine.lua
badd +1 lua/skc/plugins/themes.lua
badd +12 lua/skc/plugins/telescope.lua
badd +1 lua/skc/plugins/todocomments.lua
badd +26 lua/skc/plugins/treesitter.lua
badd +4 lua/skc/commands/autocommands/lsp.lua
badd +3 lua/skc/commands/autocommands/kittynvim.lua
badd +1 lua/skc/commands/autocommands/cd_on_directory_edit.lua
badd +1 lua/skc/commands/autocommands/highlight_on_yank.lua
badd +1 lua/skc/commands/autocommands/buffer_wipeout_on_delete.lua
badd +14 lua/skc/plugins/nvim_origami.lua
badd +1 lua/labtools/init.lua
badd +3 lua/labtools/logger.lua
badd +27 lua/skc/plugins/init.lua
badd +7 lua/skc/keymaps/init.lua
badd +1 lua/skc/commands/autosession.lua
badd +81 lua/skc/options/init.lua
badd +1 lua/skc/commands/write_output_to_register.lua
badd +40 ~/.local/share/nvim/lazy/lazy.nvim/lua/lazy/init.lua
badd +15 lua/skc/plugins/miniconfig/snippets.lua
badd +1 snippets/javascript/next-ts.json
badd +96 ~/.local/share/nvim/lazy/lazy.nvim/lua/lazy/core/plugin.lua
badd +1 after/ftplugin/c.lua
badd +1 after/ftplugin/json.lua
badd +1 after/ftplugin/make.lua
badd +1 after/ftplugin/lua.lua
argglobal
%argdel
set stal=2
tabnew +setlocal\ bufhidden=wipe
tabrewind
edit init.lua
argglobal
balt lua/skc/keymaps/init.lua
setlocal foldmethod=expr
setlocal foldexpr=v:lua.vim.lsp.foldexpr()
setlocal foldmarker={{{,}}}
setlocal foldignore=#
setlocal foldlevel=99
setlocal foldminlines=1
setlocal foldnestmax=20
setlocal foldenable
let s:l = 5 - ((4 * winheight(0) + 14) / 29)
if s:l < 1 | let s:l = 1 | endif
keepjumps exe s:l
normal! zt
keepjumps 5
normal! 0
tabnext
edit after/ftplugin/lua.lua
wincmd t
let s:save_winminheight = &winminheight
let s:save_winminwidth = &winminwidth
set winminheight=0
set winheight=1
set winminwidth=0
set winwidth=1
argglobal
balt after/ftplugin/make.lua
setlocal foldmethod=expr
setlocal foldexpr=v:lua.vim.lsp.foldexpr()
setlocal foldmarker={{{,}}}
setlocal foldignore=#
setlocal foldlevel=99
setlocal foldminlines=1
setlocal foldnestmax=20
setlocal foldenable
let s:l = 1 - ((0 * winheight(0) + 14) / 29)
if s:l < 1 | let s:l = 1 | endif
keepjumps exe s:l
normal! zt
keepjumps 1
normal! 014|
tabnext 2
set stal=1
if exists('s:wipebuf') && len(win_findbuf(s:wipebuf)) == 0 && getbufvar(s:wipebuf, '&buftype') isnot# 'terminal'
  silent exe 'bwipe ' . s:wipebuf
endif
unlet! s:wipebuf
set winheight=1 winwidth=20
let &shortmess = s:shortmess_save
let &winminheight = s:save_winminheight
let &winminwidth = s:save_winminwidth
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

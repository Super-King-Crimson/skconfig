-- Diagnostic keymaps
vim.keymap.set("n", "<Leader>dg", vim.diagnostic.setqflist, { desc = "[D]iagnostic [G]lobal (to qflist)" })
vim.keymap.set("n", "<Leader>dl", vim.diagnostic.setloclist, { desc = "[D]iagnostic [L]ocal (to loclist)" })

-- Ctrl-S to save
vim.keymap.set({ "n", "i" }, "<C-s>", "<cmd>w!<CR>")
vim.keymap.set({ "n" }, "<Leader><C-s>", "<cmd>wa<CR>", { desc = "[S]ave all" })

-- Folds
vim.keymap.set("n", "<Leader>ff", "za", { desc = "Toggle fold under cursor" })
vim.keymap.set("n", "<Leader>fF", "zA", { desc = "Toggle fold under cursor recursively" })

vim.keymap.set("n", "<Leader>fa", "zM", { desc = "[F]old [A]ll" })
vim.keymap.set("n", "<Leader>fc", "zM", { desc = "[F]old [C]lose All" })
vim.keymap.set("n", "<Leader>fo", "zR", { desc = "[F]old [O]pen all" })

-- Backspacing and undos
vim.keymap.set("!", "<C-h>", "<C-w>")
vim.keymap.set("t", "<C-BS>", "<C-h>")
vim.keymap.set("i", "<C-h>", "<C-g>u<C-w>")

vim.keymap.set("!", "<C-BS>", "<C-w>")
vim.keymap.set("i", "<C-BS>", "<C-g>u<C-w>")

-- Making macros easier to use
vim.keymap.set("n", "<leader>m", "@q", { desc = "Execute contents of [m]acro" })
vim.keymap.set("v", "<leader>m", ":norm! @q<CR>", { desc = "Execute contents of [m]acro" })
vim.keymap.set("n", "<leader>M", "qq", { desc = "Start recording macro" })

-- Location/quickfix list stuff
vim.keymap.set("n", "<Leader>h", "[q", { desc = "Quickfix list prev", remap = true })
vim.keymap.set("n", "<Leader>l", "]q", { desc = "Quickfix list next", remap = true })
vim.keymap.set("n", "H", "[l", { desc = "Location list prev", remap = true })
vim.keymap.set("n", "L", "]l", { desc = "Location next next", remap = true })

-- go to init.lua
vim.keymap.set("n", "<Leader>nn", "<cmd>e $MYVIMRC<CR>", { desc = "Edit $MYVIMRC" })

vim.keymap.set({ "", "!", "t" }, "<C-x><C-x>", "<C-\\><C-n>", { desc = "Universal Escape" })
vim.keymap.set("n", "<Leader>.", "<cmd>cd %:h<CR>", { desc = "Set workspace directory to that of current buffer" })

-- If you delete text with c, it will not overwrite the default register
vim.keymap.set("", "c", "\"_c")
vim.keymap.set("n", "cc", "^\"_c$")

-- buffer signature expansion for lsp
vim.keymap.set("i", "<C-j>", "")
vim.keymap.set("i", "<C-k>", vim.lsp.buf.signature_help)

vim.keymap.set("", "<leader>j", "}", { desc = "Jump down to empty line" })
vim.keymap.set("", "<leader>k", "{", { desc = "Jump up to empty line" })

-- Better jk (spans wrapped lines)
vim.keymap.set("", "j", "gj")
vim.keymap.set("", "k", "gk")
-- Not in operator pending mode so dj still deletes two lines down
vim.keymap.del("o", "j")
vim.keymap.del("o", "k")

-- in case for some reason you WANT to skip a long ass line
vim.keymap.set("", "gj", "j")
vim.keymap.set("", "gk", "k")

vim.keymap.set("", "gh", "g^", { desc = "[G]o to beginning of line" })
vim.keymap.set("", "gl", "g$", { desc = "[G]o to end of line" })

vim.keymap.set("", "<C-j>",  "3gj")
vim.keymap.set("", "<C-k>", "3gk")
-- Opens line below/above but stays in normal mode
vim.keymap.set("n", "<A-o>", 'o<Esc>"_cc<Esc>')
vim.keymap.set("n", "<A-O>", 'O<Esc>"_cc<Esc>')

-- Clicking esc also turns off any macros and clears search highlights
vim.keymap.set("n", "<Esc>", "<Esc>q<Esc><cmd>noh<CR>")

-- tab util functions
local function tabnext()
  for _ = 1, vim.v.count1 do
    vim.cmd("tabn")
  end
end

local function tabprev()
  for _ = 1, vim.v.count1 do
    vim.cmd("tabp")
  end
end

-- switch tabs
local altLocalLeader = "<A-" .. vim.g.maplocalleader .. ">"
vim.keymap.set({ "", "!" }, altLocalLeader, "<Esc>g<Tab>")

vim.keymap.set("n", "<LocalLeader>J", "<cmd>tabfirst<CR>")
vim.keymap.set("n", "<LocalLeader>j", tabprev)
vim.keymap.set("n", "<LocalLeader>k", tabnext)
vim.keymap.set("n", "<LocalLeader>K", "<cmd>tablast<CR>")

vim.keymap.set({ "", "!", "t" }, "<A-1>", "<cmd>1tabnext<CR>")
vim.keymap.set({ "", "!", "t" }, "<A-2>", "<cmd>2tabnext<CR>")
vim.keymap.set({ "", "!", "t" }, "<A-3>", "<cmd>3tabnext<CR>")
vim.keymap.set({ "", "!", "t" }, "<A-4>", "<cmd>4tabnext<CR>")
vim.keymap.set({ "", "!", "t" }, "<A-5>", "<cmd>5tabnext<CR>")
vim.keymap.set({ "", "!", "t" }, "<A-6>", "<cmd>6tabnext<CR>")
vim.keymap.set({ "", "!", "t" }, "<A-7>", "<cmd>7tabnext<CR>")
vim.keymap.set({ "", "!", "t" }, "<A-8>", "<cmd>8tabnext<CR>")
vim.keymap.set({ "", "!", "t" }, "<A-9>", "<cmd>9tabnext<CR>")
vim.keymap.set({ "", "!", "t" }, "<A-0>", "<cmd>10tabnext<CR>")

-- move tabs
vim.keymap.set("n", "<LocalLeader>H", "<cmd>tabm0<CR>")
vim.keymap.set("n", "<LocalLeader>h", "<cmd>tabm-<CR>")
vim.keymap.set("n", "<LocalLeader>l", "<cmd>tabm+<CR>")
vim.keymap.set("n", "<LocalLeader>L", "<cmd>tabm<CR>")

-- open tabs
vim.keymap.set("n", "<LocalLeader>n", "<cmd>tabe<CR>")
vim.keymap.set("n", "<LocalLeader>p", "<cmd>tab sp<CR>")

-- close tabs
vim.keymap.set("n", "<LocalLeader>x", "<cmd>tabc<CR>")

vim.keymap.set("n", "<LocalLeader>ch", "<cmd>0,.-1tabdo tabc<CR>")
vim.keymap.set("n", "<LocalLeader>cl", "<cmd>.+1,$tabdo tabc<CR>")

vim.keymap.set("n", "<LocalLeader>o", ":tabo<CR>")

-- highlights to end of line
vim.keymap.set("n", "vv", "v$h")

-- replace highlighted on paste and sends the stuff you replaced to black hole register
vim.keymap.set("v", "p", '"_dP')
vim.keymap.set("n", "<Leader>?d", '"=getcwd()<CR>p', { desc = "Pastes current working [d]irectory" })
vim.keymap.set("n", "<Leader>?f", [=["=expand('%:p')<CR>p]=], { desc = "Pastes current path of current [f]ile" })

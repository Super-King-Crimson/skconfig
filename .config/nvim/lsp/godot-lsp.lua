local root_markers = { "project.godot" }
local filetypes = { "gdscript", "gd" }
local HOST = "127.0.0.1"
local PORT = 9090
local sysobj

-- uses a different name so that we can get it to run but not activate
vim.lsp.config("godot-lsp-connect", {
  cmd = vim.lsp.rpc.connect(HOST, PORT),
  filetypes = filetypes,
  root_markers = root_markers,
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("SKC_GodotLSPStart", { clear = true }),
  pattern = filetypes,
  callback = function(args)
    if sysobj then return end

    local bufname = vim.api.nvim_buf_get_name(args.buf)
    if bufname == "" then return end

    local root = vim.fs.root(bufname, root_markers)
    if not root then return end

    -- watchdog so that the godot instance we spin up is killed if nvim terminates for any reason
    sysobj = vim.system({
      "sh",
      "-c",
      "godot --editor --headless --lsp-port " .. tostring(PORT) .. " " .. vim.fs.joinpath(root, "project.godot") .. " &\n"..
      [[
child=$!
while kill -0 "$1" 2>/dev/null; do
  sleep 0.1
done;
kill "$child" 2>/dev/null
exit
]],
    "sh",
    tostring(vim.fn.getpid())
    }, { detach = true })

    local timer = vim.uv.new_timer()
    assert(timer)

    -- polls every 250ms to see if lsp has connected
    timer:start(0, 250, function()
      local client = vim.uv.new_tcp()
      assert(client)

      client:connect(HOST, PORT, function(err)
        if not client:is_closing() then
          client:close()
        end

        if not err then
          timer:stop()
          vim.schedule(function()
            vim.lsp.enable("godot-lsp-connect")
          end)
        end
      end)
    end)
  end,
})

return {}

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
    vim.notify("wtf", vim.log.levels.WARN)
    vim.notify("wtf", vim.log.levels.WARN)
    vim.notify("wtf", vim.log.levels.WARN)
    if sysobj then return end

    local bufname = vim.api.nvim_buf_get_name(args.buf)
    if bufname == "" then return end

    local root = vim.fs.root(bufname, root_markers)
    if not root then return end

    sysobj = vim.system({
      "godot",
      "--editor",
      "--headless",
      "--lsp-port",
      tostring(PORT),
      vim.fs.joinpath(root, "project.godot")
    })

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

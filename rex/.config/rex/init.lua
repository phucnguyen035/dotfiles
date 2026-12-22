local amber = dofile(os.getenv("HOME") .. "/.local/share/rex/amber/amber.lua")

amber.setup({
  plugins = {
    { "rawnly/smart-splits-backend-rex", main = "smart-splits-rex", opts = { resize_amount = 3 } },
  },
})

local leader = "ctrl+a"
-- press the leader twice to send it to the terminal
rex.bind(leader .. ">" .. leader, "pane.send_key", { key = leader })
-- leader then ? lists the keys that can come next (US layout)
rex.bind(leader .. ">shift+/", "client.key_hints.show")

-- smart-splits: forwards the key to Neovim when it is in the foreground
for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind("ctrl+" .. key, "smart_splits_focus", { direction = direction, key = "ctrl+" .. key })
  rex.bind("alt+" .. key, "smart_splits_resize", { direction = direction, key = "alt+" .. key })
end

-- lazygit in a floating pane, started in the focused pane's directory
rex.action({
  name = "float_lazygit",
  title = "Float: Lazygit",
  run = function(ctx)
    local process = ctx.block_id and rex.block.call("com.superlogical.terminal", "process", {})
    local layer, err = rex.session.new_layer({
      bounds = { 0.05, 0.05, 0.9, 0.9 }, -- x, y, width, height as window fractions
      focus = true,
      layout = rex.layout.block({
        flavor = "com.superlogical.terminal.shell",
        options = {
          command = { "lazygit" },
          cwd = process and process.foreground and process.foreground.cwd,
        },
      }),
    })
    if not layer then
      error(err, 0)
    end
    return { layer_id = layer.layer_id, block_id = layer.block_ids[1] }
  end,
})
rex.bind("alt+shift+g", "float_lazygit")
rex.bind(leader .. ">g", "float_lazygit")

function unminimize()
  hl.dispatch(hl.dsp.window.move({ workspace = hl.get_active_workspace(), follow = false }))
  hl.dispatch(hl.dsp.workspace.toggle_special("minimized"))
  hl.dispatch(hl.dsp.submap("reset"))
end

hl.define_submap("unminimize", function()
  hl.bind("SUPER + H", hl.dsp.focus({ direction = "l" }))
  hl.bind("SUPER + J", hl.dsp.focus({ direction = "d" }))
  hl.bind("SUPER + K", hl.dsp.focus({ direction = "u" }))
  hl.bind("SUPER + L", hl.dsp.focus({ direction = "r" }))
  hl.bind("Return", unminimize)
  hl.bind("mouse:272", unminimize, { mouse = true })
  hl.bind("Escape", function()
    hl.dispatch(hl.dsp.workspace.toggle_special("minimized"))
    hl.dispatch(hl.dsp.submap("reset"))
  end)
end)

hl.bind("SUPER + SHIFT + M", function()
  hl.dispatch(hl.dsp.workspace.toggle_special("minimized"))
  hl.dispatch(hl.dsp.submap("unminimize"))
end)

hl.bind("SUPER + M", function()
  hl.dispatch(hl.dsp.window.move({ workspace = "special:minimized", follow = false }))
end)

hl.on("window.minimize", function(win, hide)
  if (hide) then
    hl.dispatch(hl.dsp.window.move({ window = win, workspace = "special:minimized", follow = false }))
  else
    hl.dispatch(hl.dsp.window.move({ window = win, workspace = hl.get_active_workspace(), follow = false }))
  end
end)

hl.workspace_rule({
  workspace = "special:minimized",
  layout = "lua:grid"
})

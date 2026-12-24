-- Apps
hl.bind("SUPER + R", hl.dsp.exec_cmd("rofi -show-icons -show combi -run-command 'uwsm app -- {cmd}'"))
hl.bind("SUPER + B", hl.dsp.exec_cmd("uwsm app -- librewolf"))
hl.bind("SUPER + X", hl.dsp.exec_cmd("uwsm app -- foot"))
hl.bind("SUPER + E", hl.dsp.exec_cmd("uwsm app -- pcmanfm-qt"))

-- Move around
hl.bind("SUPER + H", hl.dsp.focus({ direction = "l" }))
hl.bind("SUPER + J", hl.dsp.focus({ direction = "d" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "u" }))
hl.bind("SUPER + L", hl.dsp.focus({ direction = "r" }))

hl.bind("SUPER + SHIFT + H", function()
  local ws = hl.get_active_special_workspace() or hl.get_active_workspace()
  if (ws ~= nil and ws.tiled_layout == "scrolling") then
    hl.dispatch(hl.dsp.layout("swapcol l"))
  else
    hl.dispatch(hl.dsp.window.move({ direction = "l" }))
  end
end)
hl.bind("SUPER + SHIFT + J", hl.dsp.window.move({ direction = "d" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind("SUPER + SHIFT + L", function()
  local ws = hl.get_active_special_workspace() or hl.get_active_workspace()
  if (ws and ws.tiled_layout == "scrolling") then
    hl.dispatch(hl.dsp.layout("swapcol r"))
  else
    hl.dispatch(hl.dsp.window.move({ direction = "r" }))
  end
end)

hl.bind("SUPER + U", hl.dsp.layout("consume_or_expel prev"))
hl.bind("SUPER + I", hl.dsp.layout("consume_or_expel next"))
hl.bind("SUPER + O", hl.dsp.layout("colresize +conf"))

-- Resize
hl.bind("SUPER + CTRL + H", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + J", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + K", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + L", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })

-- Mouse
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Window controls
hl.bind("SUPER + SHIFT + Q", hl.dsp.window.close())
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = 1 }))
hl.bind("SUPER + SHIFT + F", hl.dsp.window.fullscreen())
hl.bind("SUPER + T", hl.dsp.window.float())
-- hl.bind("SUPER + M", hl.dsp.window.move({ workspace = "special:minimize", follow = false }))

-- Workspaces
hl.bind("SUPER + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind("SUPER + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind("SUPER + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind("SUPER + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind("SUPER + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind("SUPER + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind("SUPER + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind("SUPER + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind("SUPER + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind("SUPER + 0", hl.dsp.focus({ workspace = 10 }))

hl.bind("SUPER + SHIFT + 1", hl.dsp.window.move({ workspace = 1, follow = false }))
hl.bind("SUPER + SHIFT + 2", hl.dsp.window.move({ workspace = 2, follow = false }))
hl.bind("SUPER + SHIFT + 3", hl.dsp.window.move({ workspace = 3, follow = false }))
hl.bind("SUPER + SHIFT + 4", hl.dsp.window.move({ workspace = 4, follow = false }))
hl.bind("SUPER + SHIFT + 5", hl.dsp.window.move({ workspace = 5, follow = false }))
hl.bind("SUPER + SHIFT + 6", hl.dsp.window.move({ workspace = 6, follow = false }))
hl.bind("SUPER + SHIFT + 7", hl.dsp.window.move({ workspace = 7, follow = false }))
hl.bind("SUPER + SHIFT + 8", hl.dsp.window.move({ workspace = 8, follow = false }))
hl.bind("SUPER + SHIFT + 9", hl.dsp.window.move({ workspace = 9, follow = false }))
hl.bind("SUPER + SHIFT + 0", hl.dsp.window.move({ workspace = 10, follow = false }))

-- Screen content
hl.bind("PRINT", hl.dsp.exec_cmd("hyprscreenshot -n"))
hl.bind("SHIFT + PRINT", function()
  local win = hl.get_active_window()
  if win ~= nil then
    hl.exec_cmd(string.format(
      "hyprscreenshot -n --action copy,save -r '%i,%i %ix%i'",
      win.at.x, win.at.y,
      win.size.x, win.size.y))
  end
end)
hl.bind("SUPER + PRINT", function()
  local m = hl.get_active_monitor()
  if m ~= nil then
    hl.exec_cmd("hyprscreenshot -n --action copy,save -m '" .. m.name .. "'")
  end
end)
hl.bind("CTRL + PRINT", hl.dsp.exec_cmd("hyprpicker -a -u 150"))

-- Other
hl.bind("SUPER + SHIFT + Escape", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind("XF86AudioLowerVolume", hl.dsp.global("quickshell:volDown"), { repeating = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.global("quickshell:volUp"), { repeating = true })
hl.bind("XF86AudioMute", hl.dsp.global("quickshell:volMute"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SOURCE@ toggle"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), { repeating = true })

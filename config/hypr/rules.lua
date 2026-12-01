-- Smart border
hl.window_rule({
  match = {
    float = false,
    workspace = "w[tv1]"
  },
  border_size = 0
})


hl.window_rule({
  match = {
    class = "flameshot"
  },
  no_anim = true,
  float = true
})

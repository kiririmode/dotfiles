-- cmd+k: 端末を消去する。セッションピッカーは shift+cmd+k に移す
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("shift+cmd+k", "session.switch")

-- tmux (~/.tmux.conf)、prefix は ctrl+t
rex.bind("ctrl+t>ctrl+t", "pane.send_key", { key = "ctrl+t" })
rex.bind("ctrl+t>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+t>-", "pane.split", { direction = "down" })
rex.bind("ctrl+t>b", "pane.move_to_new_tab")
rex.bind("ctrl+t>q", "pane.close")

-- ペインのリサイズ。ctrl+t>ctrl+r で repeat モードに入ると、prefix なしで連打できる
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+t>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("ctrl+t>shift+h", "pane.resize", { amount = 2, direction = "left" })
rex.bind("repeat/shift+h", "pane.resize", { amount = 2, direction = "left" })
rex.bind("ctrl+t>shift+j", "pane.resize", { amount = 2, direction = "down" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 2, direction = "down" })
rex.bind("ctrl+t>shift+k", "pane.resize", { amount = 2, direction = "up" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 2, direction = "up" })
rex.bind("ctrl+t>shift+l", "pane.resize", { amount = 2, direction = "right" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 2, direction = "right" })

rex.bind("ctrl+t>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+t>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+t>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+t>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+t>shift+.", "pane.move", { direction = "down" })
rex.bind("ctrl+t>shift+,", "pane.move", { direction = "up" })
rex.bind("ctrl+t>ctrl+k", "session.close")
rex.bind("ctrl+t>shift+n", "session.next")
rex.bind("ctrl+t>shift+p", "session.previous")
rex.bind("ctrl+t>r", "client.config.reload")

-- Ghostty (~/.config/ghostty/config)
rex.bind("cmd+r", "client.config.reload")

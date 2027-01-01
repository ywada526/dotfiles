-- Rex configuration
-- https://www.superlogical.com/rex/docs/customize/config
-- Apply with `rex config check && rex config reload`.
-- Font, padding, Option key and inactive pane opacity live in the app's Settings.
-- New tab, session, split and close use the default Cmd shortcuts.

-- Pane focus movement (direct, no prefix).
rex.bind("alt+h", "pane.focus.left")
rex.bind("alt+j", "pane.focus.down")
rex.bind("alt+k", "pane.focus.up")
rex.bind("alt+l", "pane.focus.right")

-- Session movement (direct, no prefix).
rex.bind("alt+cmd+k", "session.previous")
rex.bind("alt+cmd+j", "session.next")

-- Tab movement. Karabiner's "タブ移動" rule turns these into Shift+Cmd+[ / ],
-- which Rex binds by default; these cover machines without that rule.
rex.bind("alt+cmd+h", "client.tab.previous")
rex.bind("alt+cmd+l", "client.tab.next")

-- Cmd+Z sends ^_ (0x1f, same byte as Ctrl+/): undo for editors that bind it.
rex.bind("cmd+z", "pane.send_key", { key = "ctrl+/" })

-- Shift+Enter sends Meta+Enter: newline without submit in CLIs that support it.
rex.bind("shift+enter", "pane.send_key", { key = "alt+enter" })

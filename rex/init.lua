-- Migrated from tmux (~/.config/tmux/tmux.keybinds.conf). Prefix: ctrl+a.

-- tmux.keybinds.conf:4  bind-key C-a send-prefix
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- tmux.keybinds.conf:7-8  swap window left/right
rex.bind("ctrl+shift+left", "client.tab.move", { direction = "backward" })
rex.bind("ctrl+shift+right", "client.tab.move", { direction = "forward" })

-- tmux.keybinds.conf:11-14  resize panes by 5
rex.bind("ctrl+a>shift+up", "pane.resize", { direction = "up", amount = 5 })
rex.bind("ctrl+a>shift+down", "pane.resize", { direction = "down", amount = 5 })
rex.bind("ctrl+a>shift+left", "pane.resize", { direction = "left", amount = 5 })
rex.bind("ctrl+a>shift+right", "pane.resize", { direction = "right", amount = 5 })

-- tmux.keybinds.conf:17  reload config
rex.bind("ctrl+a>r", "client.config.reload")

-- tmux built-in prefix bindings (not in your config files, but active in tmux)
rex.bind("ctrl+a>c", "client.tab.new")                       -- new-window
rex.bind("ctrl+a>n", "client.tab.next")                      -- next-window
rex.bind("ctrl+a>p", "client.tab.previous")                  -- previous-window
rex.bind("ctrl+a>,", "client.tab.rename")                    -- rename-window
rex.bind("ctrl+a>shift+7", "client.tab.close")               -- & kill-window
rex.bind("ctrl+a>shift+4", "session.rename")                 -- $ rename-session
rex.bind("ctrl+a>shift+5", "pane.split", { direction = "right" }) -- % split-window -h
rex.bind("ctrl+a>shift+'", "pane.split", { direction = "down" })  -- " split-window
rex.bind("ctrl+a>shift+9", "session.previous")               -- ( switch-client -p
rex.bind("ctrl+a>shift+0", "session.next")                   -- ) switch-client -n
rex.bind("ctrl+a>s", "session.switch")                       -- choose-tree -s
rex.bind("ctrl+a>w", "pane.go_to")                           -- choose-tree -w
rex.bind("ctrl+a>shift+1", "pane.move_to_new_tab")           -- ! break-pane
rex.bind("ctrl+a>shift+;", "client.palette.toggle")          -- : command-prompt
rex.bind("ctrl+a>shift+e", "pane.balance")                   -- E spread panes evenly
rex.bind("ctrl+a>[", "pane.copy_mode.enter")                 -- copy-mode
rex.bind("ctrl+a>]", "pane.paste")                           -- paste-buffer
rex.bind("ctrl+a>o", "pane.focus_next")                      -- select-pane next
rex.bind("ctrl+a>x", "client.close")                         -- kill-pane (same action as cmd+w)
rex.bind("ctrl+a>z", "pane.zoom")                            -- resize-pane -Z
rex.bind("ctrl+a>up", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>down", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>left", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>right", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>ctrl+up", "pane.resize", { direction = "up", amount = 1 })
rex.bind("ctrl+a>ctrl+down", "pane.resize", { direction = "down", amount = 1 })
rex.bind("ctrl+a>ctrl+left", "pane.resize", { direction = "left", amount = 1 })
rex.bind("ctrl+a>ctrl+right", "pane.resize", { direction = "right", amount = 1 })
rex.bind("ctrl+a>alt+up", "pane.resize", { direction = "up", amount = 5 })
rex.bind("ctrl+a>alt+down", "pane.resize", { direction = "down", amount = 5 })
rex.bind("ctrl+a>alt+left", "pane.resize", { direction = "left", amount = 5 })
rex.bind("ctrl+a>alt+right", "pane.resize", { direction = "right", amount = 5 })

-- Ported from ~/.config/zsh/scripts/tmux.zsh -------------------------------


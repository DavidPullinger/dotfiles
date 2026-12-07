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


-- Ported from ~/.config/zsh/scripts/tmux.zsh -------------------------------

-- tmux_new (tmux.keybinds.conf:22, alt+n): pick a directory under ~/work or
-- ~/personal, then switch to the session named after it, creating it if needed.
-- Session name is <git-toplevel>-<dir> inside a repo, else <dir>.
local FD = "/opt/homebrew/bin/fd"
local GIT = "/usr/bin/git"
local EXCLUDE = { "node_modules", ".git", "target", "dist", "build", "__pycache__",
  "venv", ".venv", ".terraform", ".cache", ".local", ".cargo", ".rustup", ".nvm",
  ".asdf", ".pyenv", ".rbenv", "Library" }

local function basename(p) return (p:gsub("/+$", ""):match("([^/]+)$")) end

rex.action{
  name = "session_from_dir",
  title = "New Session from Directory…",
  run = function(ctx, args)
    local home = os.getenv("HOME")
    local argv = { FD, ".", "--type", "d", "--max-depth", "4", "--absolute-path" }
    for _, e in ipairs(EXCLUDE) do argv[#argv + 1] = "-E"; argv[#argv + 1] = e end
    argv[#argv + 1] = home .. "/work"
    argv[#argv + 1] = home .. "/personal"
    local r = rex.exec(argv, { timeout = 15 })
    if not r or r.stdout == "" then return end

    local items = {}
    for line in r.stdout:gmatch("[^\n]+") do
      if #items >= 2000 then break end
      local dir = line:gsub("/+$", "")
      items[#items + 1] = { id = dir, title = (dir:gsub("^" .. home:gsub("%p", "%%%0"), "~")) }
    end

    local dir = rex.ui.pick{ title = "New session from directory", items = items }
    if not dir then return end

    local name = basename(dir)
    local top = rex.exec({ GIT, "-C", dir, "rev-parse", "--show-toplevel" })
    if top and top.ok and top.stdout ~= "" then
      name = basename((top.stdout:gsub("%s+$", ""))) .. "-" .. name
    end

    local list = rex.call("session.list") or { sessions = {} }
    for _, s in ipairs(list.sessions or {}) do
      if s.label == name then
        rex.client.queue("session.select", { session_id = s.session_id })
        return
      end
    end

    local created, err = rex.call("session.create", {
      label = name,
      initial_windows = { {
        layout = { block = { flavor = "com.superlogical.terminal.shell", options = { cwd = dir } } },
      } },
    })
    if not created then error("could not create session: " .. tostring(err)) end
    rex.client.queue("session.select", { session_id = created.session_id })
  end,
}
rex.bind("alt+n", "session_from_dir")

-- tmux_switch (tmux.keybinds.conf:21, ctrl+space): Rex's own session picker
-- already fuzzy-finds and switches sessions.
rex.bind("ctrl+space", "session.switch")


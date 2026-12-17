-- Launch or Focus Terminal with Ctrl-⌘-1
hs.hotkey.bind({"ctrl-cmd"}, '1', function()
  hs.application.launchOrFocus("/Applications/Ghostty.app")
end)

local ghosttyBundleID = "com.mitchellh.ghostty"

hs.hotkey.bind({"cmd", "ctrl"}, "Return", function()
    local app = hs.application.get(ghosttyBundleID)
    if not app then
        -- Launches Ghostty (automatically opens one initial window)
        hs.application.launchOrFocusByBundleID(ghosttyBundleID)
    else
        -- Brings Ghostty to the front and triggers "New Window"
        app:activate()
        app:selectMenuItem({"File", "New Window"})
    end
end)

-- Regenerate Ghostty themes from the desktop wallpaper whenever it changes.
-- The script no-ops if the wallpaper is unchanged, so spurious triggers
-- (e.g. Index.plist touched on lock/wake) are cheap.
local wallpaperThemeScript = os.getenv("HOME") .. "/bin/ghostty-wallpaper-theme"
local wallpaperStoreDir = os.getenv("HOME") .. "/Library/Application Support/com.apple.wallpaper/Store"
local wallpaperThemeTask = nil
local wallpaperThemeTimer = nil

local function updateGhosttyTheme()
  if wallpaperThemeTask and wallpaperThemeTask:isRunning() then
    -- Something changed mid-run; run again once it finishes.
    wallpaperThemeTimer = hs.timer.doAfter(2, updateGhosttyTheme)
    return
  end
  wallpaperThemeTask = hs.task.new(wallpaperThemeScript, function(code, _, stderr)
    if code ~= 0 then
      hs.printf("ghostty-wallpaper-theme exited %d: %s", code, stderr)
    end
  end)
  wallpaperThemeTask:start()
end

wallpaperThemeWatcher = hs.pathwatcher.new(wallpaperStoreDir, function()
  if wallpaperThemeTimer then wallpaperThemeTimer:stop() end
  wallpaperThemeTimer = hs.timer.doAfter(1, updateGhosttyTheme)
end):start()

-- Catch up on anything missed while Hammerspoon wasn't running.
updateGhosttyTheme()

-- Launch or Focus Firefox with Ctrl-⌘-2
hs.hotkey.bind({"ctrl-cmd"}, '2', function()
  hs.application.launchOrFocus("/Applications/Firefox.app")
end)

-- Launch or Focus Teams with Ctrl-⌘-3
hs.hotkey.bind({"ctrl-cmd"}, '3', function()
  hs.application.launchOrFocus("/Applications/Microsoft Teams.app")
end)

-- Launch or Focus Outlook with Ctrl-⌘-4
hs.hotkey.bind({"ctrl-cmd"}, '4', function()
  hs.application.launchOrFocus("/Applications/Microsoft Outlook.app")
end)

-- Launch or Focus OneNote with Ctrl-⌘-5
hs.hotkey.bind({"ctrl-cmd"}, '5', function()
  hs.application.launchOrFocus("/Applications/Microsoft OneNote.app")
end)

-- Launch or Focus Obsidian with Ctrl-⌘-6
hs.hotkey.bind({"ctrl-cmd"}, '6', function()
  hs.application.launchOrFocus("/Applications/Obsidian.app")
end)

-- Launch or Focus Zoom with Ctrl-⌘-7
hs.hotkey.bind({"ctrl-cmd"}, '7', function()
  hs.application.launchOrFocus("/Applications/zoom.us.app")
end)

-- Launch or Focus Spotify with Ctrl-⌘-8
hs.hotkey.bind({"ctrl-cmd"}, '8', function()
  hs.application.launchOrFocus("/Applications/Spotify.app")
end)

-- Launch or Focus Cursor with Ctrl-⌘-9
hs.hotkey.bind({"ctrl-cmd"}, '9', function()
  hs.application.launchOrFocus("/Applications/Cursor.app")
end)

-- Snap the focused window to a fraction of its screen (no animation)
local function snap(unit)
  local win = hs.window.focusedWindow()
  if win then
    win:moveToUnit(unit, 0)
  end
end

-- Left Half with Shift-Alt-Left
hs.hotkey.bind({"shift-alt"}, "left", function()
  snap(hs.layout.left50)
end)

-- Right Half with Shift-Alt-Right
hs.hotkey.bind({"shift-alt"}, "right", function()
  snap(hs.layout.right50)
end)

-- Maximize with Shift-Alt-Return
hs.hotkey.bind({"shift-alt"}, "return", function()
  snap(hs.layout.maximized)
end)

-- Top-Left with Shift-Alt-U
hs.hotkey.bind({"shift-alt"}, "u", function()
  snap(hs.geometry.rect(0, 0, 0.5, 0.5))
end)

-- Top-Right with Shift-Alt-I
hs.hotkey.bind({"shift-alt"}, "i", function()
  snap(hs.geometry.rect(0.5, 0, 0.5, 0.5))
end)

-- Bottom-Left with Shift-Alt-J
hs.hotkey.bind({"shift-alt"}, "j", function()
  snap(hs.geometry.rect(0, 0.5, 0.5, 0.5))
end)

-- Bottom-Right with Shift-Alt-K
hs.hotkey.bind({"shift-alt"}, "k", function()
  snap(hs.geometry.rect(0.5, 0.5, 0.5, 0.5))
end)

-- Center with Shift-Alt-C
hs.hotkey.bind({"shift-alt"}, "c", function()
  snap(hs.geometry.rect(0.1, 0.02, 0.8, 0.96))
end)

-- Top/center for Zoom
hs.hotkey.bind({"shift-alt"}, "z", function()
  snap(hs.geometry.rect(0.2, 0.01, 0.6, 0.6))
end)

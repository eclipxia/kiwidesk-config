-- KiwiDesk configuration
-- Docs: https://github.com/KiwiCanopy/KiwiDesk
--
-- Everyday settings live in the Settings window;
-- this file is for optional custom Lua. Comments
-- only by default — the built-in defaults apply
-- until a line below is uncommented.

-- One value for all gaps (the built-in default):
-- KiwiDesk.set_gap_global(10)

-- Every Space has its own layout; the first
-- argument is the SPACE id (number or name),
-- never a monitor. All Spaces
-- default to "bsp". Modes: bsp | stack |
-- scrolling | monocle | grid | floating
-- KiwiDesk.set_mode(1, "stack")
-- KiwiDesk.set_mode("music", "floating")

-- Windows that should never be tiled:
-- float_rules = { "com.apple.calculator" }

-- Apps KiwiDesk should never manage at all:
-- ignore_rules = { "eu.exelban.Stats" }

-- Send apps to fixed Spaces:
-- app_rules = {
--   ["com.spotify.client"] = "music"
-- }

-- Send windows whose title contains a fragment to
-- their own Space (beats app_rules):
-- titled_app_rules = {
--   ["com.brave.browser:Work"] = "work"
-- }

-- Load a saved profile per macOS Desktop
-- (the Mission Control number):
-- KiwiDesk.bind_profile_to_desktop(
--     2, "Creator Studio")

-- Keybindings:
-- KiwiDesk.bind("cmd+alt+left", function()
--     KiwiDesk.focus("left")
-- end)

-- Super (cmd) + hjkl: focus/scroll; Super+Shift + hjkl: move window
KiwiDesk.bind("cmd+h", function() KiwiDesk.focus_space_window("prev") end)
KiwiDesk.bind("cmd+l", function() KiwiDesk.focus_space_window("next") end)
KiwiDesk.bind("cmd+j", function() KiwiDesk.focus_space_next() end)
KiwiDesk.bind("cmd+k", function() KiwiDesk.focus_space_previous() end)
KiwiDesk.bind("cmd+shift+h", function() KiwiDesk.swap("left") end)
KiwiDesk.bind("cmd+shift+l", function() KiwiDesk.swap("right") end)
KiwiDesk.bind("cmd+shift+j", function() KiwiDesk.move_to_space_and_follow(tonumber(KiwiDesk.get_state().active_space) + 1) end)
KiwiDesk.bind("cmd+shift+k", function() KiwiDesk.move_to_space_and_follow(tonumber(KiwiDesk.get_state().active_space) - 1) end)

-- Always open a NEW window/instance (launchers like Sol just refocus the running app)
KiwiDesk.bind("cmd+return", function() KiwiDesk.exec("open -na kitty") end)
KiwiDesk.bind("alt+b", function() KiwiDesk.exec("open -na 'Brave Browser' --args --new-window") end)

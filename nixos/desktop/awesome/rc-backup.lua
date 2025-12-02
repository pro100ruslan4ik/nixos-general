local awful = require("awful")
local beautiful = require("beautiful")
local gears = require("gears")

beautiful.init(gears.filesystem.get_themes_dir() .. "default/theme.lua")

modkey = "Mod4"

-- awful.screen.connect_for_each_screen(function(s)
--     awful.tag({ "1", "2", "3" }, s, awful.layout.layouts[1])
-- end)
-- 
awful.layout.layouts = {
    awful.layout.suti.tile,
    awful.layout.suit.floating,

}

globalkeys = gears.table.join(
    awful.key({ modkey }, "Return", function() awful.spawn("alacritty") end),
    awful.key({ modkey }, "d", function() awful.spawn("dmenu_run") end),
    awful.key({ modkey, "Shift" }, "r", awesome.restart)
)

root.keys(globalkeys)


-- Hyprland config (Lua, 0.55+)
-- https://wiki.hypr.land/Configuring/Start/

local bin = os.getenv("HOME") .. "/.local/bin/"

------------------
---- MONITORS ----
------------------
-- Laptop screen is always the left-most, at 0x0.
hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x0", scale = 1.0 })
-- Any external display (HDMI, DP, USB-C, whatever port name) is placed to the right
-- automatically. To put externals on the LEFT instead, set eDP-1 position to "1920x0"
-- and use position = "auto-left" below.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.0 })

---------------------
---- MY PROGRAMS ----
---------------------
local terminal    = "kitty"
local fileManager = "nautilus"
local menu        = "wofi --show drun"

-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaync")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprpaper")

    -- sunrise-sunset night light
    hl.exec_cmd("wlsunset -l -1.3 -L 36.8 -t 4000 -T 6500")

    -- clipboard history
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
hl.env("XCURSOR_THEME", "Adwaita")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Adwaita")
hl.env("HYPRCURSOR_SIZE", "24")

-----------------------
----- PERMISSIONS -----
-----------------------
hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")

-----------------------
---- LOOK AND FEEL ----
-----------------------
hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        col = {
            active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },
    decoration = {
        rounding = 10,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = 0xee1a1a1a,
        },
        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },
    animations = {
        enabled = true,
    },
})

-- Bezier curves
hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear", { type = "bezier", points = { {0, 0}, {1, 1} } })
hl.curve("almostLinear", { type = "bezier", points = { {0.5, 0.5}, {0.75, 1} } })
hl.curve("quick", { type = "bezier", points = { {0.15, 0}, {0.1, 1} } })

-- Animations
hl.animation({ leaf = "global",         enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",         enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",        enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",      enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",     enabled = true, speed = 1.49, bezier = "linear",        style = "popin 87%" })
hl.animation({ leaf = "fadeIn",         enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",        enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",           enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",         enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",       enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",      enabled = true, speed = 1.5,  bezier = "linear",        style = "fade" })
hl.animation({ leaf = "fadeLayersIn",   enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut",  enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",     enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",   enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut",  enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

-- Layouts
hl.config({
    dwindle = { preserve_split = true },
    master  = { new_status = "master" },
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = false,
    },
})

---------------
---- INPUT ----
---------------
hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",
        follow_mouse = 1,
        sensitivity = 0.8,
        touchpad = { natural_scroll = true },
    },
})

---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER"

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("power-menu"))
hl.bind(mainMod .. " + T", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.exec_cmd("systemctl suspend"))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("hyprlock"))

-- Swap focused window with neighbor
hl.bind("SUPER + CTRL + h",    hl.dsp.window.swap({ direction = "l" }))
hl.bind("SUPER + CTRL + l",    hl.dsp.window.swap({ direction = "r" }))
hl.bind("SUPER + CTRL + up",   hl.dsp.window.swap({ direction = "u" }))
hl.bind("SUPER + CTRL + down", hl.dsp.window.swap({ direction = "d" }))
hl.bind("SUPER + Tab", hl.dsp.window.cycle_next({}))

-- Screenshots
hl.bind("Print", hl.dsp.exec_cmd([[
area=$(slurp) && f=~/Pictures/Screenshots/$(date +%Y%m%d_%H%M%S).png &&
grim -g "$area" - | tee "$f" | wl-copy && notify-send "Screenshot" "Area saved"
]]))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd([[
f=~/Pictures/Screenshots/$(date +%Y%m%d_%H%M%S).png &&
grim - | tee "$f" | wl-copy && notify-send "Screenshot" "Fullscreen saved"
]]))

-- Screen recording
hl.bind("F9", hl.dsp.exec_cmd(
    "area=$(slurp) && wf-recorder -a -g \"$area\" -f ~/Videos/Screencasts/recording_$(date +'%Y%m%d_%H%M%S').mp4 & disown && notify-send \"Recording Started (Audio + Video)\""
))
hl.bind("SHIFT + F9", hl.dsp.exec_cmd(
    "wf-recorder -a -f ~/Videos/Screencasts/recording_$(date +'%Y%m%d_%H%M%S').mp4 & disown && notify-send \"Recording Started (Audio + Video)\""
))
hl.bind("CTRL + F9", hl.dsp.exec_cmd("pkill -INT wf-recorder && notify-send \"Recording Stopped\""))

-- Night light toggle
hl.bind(mainMod .. " + F6", hl.dsp.exec_cmd("pkill wlsunset || wlsunset -t 4000 -T 6500"))

-- Move focus between windows (vim keys, crosses monitors at the edge)
hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))

-- Monitors
-- Super+.  : focus + cursor to the next monitor (left to right, wraps around)
-- Super+,  : push the focused window to the next monitor (press again to bring it back)
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd(bin .. "nextmon"))
hl.bind(mainMod .. " + comma",  hl.dsp.window.move({ monitor = "+1" }))

-- Per-monitor workspaces (see ~/.local/bin/ws)
-- Super+N        : workspace N on the focused monitor
-- Super+Shift+N  : send window to workspace N on its current monitor
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.exec_cmd(bin .. "ws go " .. i))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.exec_cmd(bin .. "ws move " .. i))
end

-- Scroll through workspaces on the focused monitor only
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "m-1" }))

-- Scratchpad
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind("SUPER + ALT + S", hl.dsp.window.move({ workspace = "e+0" }))

-- Move/resize with mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Resize active window (vim-style)
hl.bind("SUPER + ALT + h", hl.dsp.window.resize({ x = -20, y = 0, relative = true }))
hl.bind("SUPER + ALT + l", hl.dsp.window.resize({ x = 20, y = 0, relative = true }))
hl.bind("SUPER + ALT + j", hl.dsp.window.resize({ x = 0, y = 20, relative = true }))
hl.bind("SUPER + ALT + k", hl.dsp.window.resize({ x = 0, y = -20, relative = true }))

-- Media / brightness keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- Firefox Picture-in-Picture
hl.window_rule({
    name = "pip-float",
    match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" },
    float = true,
    size = "214 128",
    move = "1700 26",
})
hl.window_rule({
    name = "pip-tag",
    match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" },
    tag = "+picture-in-picture",
})
hl.window_rule({
    name = "pip-pin",
    match = { tag = "picture-in-picture" },
    pin = true,
    animation = "slide right",
})

-- Nautilus
hl.window_rule({
    name = "nautilus",
    match = { class = "^org.gnome.Nautilus$" },
    float = true, size = "1013 579", move = "475 181",
})

-- Ignore maximize requests
hl.window_rule({
    name = "no_maximize",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix XWayland dragging issues
hl.window_rule({
    name = "fix_xwayland_drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

-- Transparency for all application windows
hl.window_rule({
    name = "global-transparency",
    match = { class = ".*" },
    opacity = "0.93 override 0.90 override",
})

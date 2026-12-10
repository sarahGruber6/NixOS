-- Hyprland 0.57 config. Lives at ~/.config/hypr/hyprland.lua

local home    = os.getenv("HOME")
local scripts = home .. "/.config/hypr/scripts/"
local mod     = "SUPER"

-- Colors from the current wallpaper (written by matugen). Falls back if missing.
local ok, c = pcall(dofile, home .. "/.config/hypr/colors.lua")
if not ok or type(c) ~= "table" then
    c = { primary = "e2c08d", secondary = "d6c4a8", tertiary = "b3cfa9", surface = "14120f", outline_variant = "4c463e" }
end

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

---------------------------------------------------------------- Autostart
hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("sleep 1 && awww img " .. home .. "/.cache/current-wallpaper")
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaync")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("wl-paste --watch cliphist store")
end)

---------------------------------------------------------------- Look: gritty glass
hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 12,
        border_size = 2,
        col = {
            active_border   = { colors = { "rgba(" .. c.primary .. "ee)", "rgba(" .. c.tertiary .. "ee)" }, angle = 45 },
            inactive_border = "rgba(" .. c.outline_variant .. "aa)",
        },
        resize_on_border = true,
        layout = "dwindle",
    },

    decoration = {
        rounding = 12,
        active_opacity = 0.92,    -- see-through windows (HyDE look)
        inactive_opacity = 0.82,
        shadow = {
            enabled = true,
            range = 18,
            render_power = 3,
            color = 0xcc000000,
        },
        blur = {
            enabled = true,
            size = 8,
            passes = 3,
            noise = 0.06,         -- film grain in the glass (the "gritty" part)
            contrast = 1.0,
            brightness = 0.85,
            vibrancy = 0.2,
            popups = true,
            -- variant = "frost", -- try "frost" or "acrylic" for a fancier glass effect
        },
    },

    animations = { enabled = true },
    dwindle = { preserve_split = true },

    input = {
        kb_layout = "us",
        follow_mouse = 1,
        touchpad = { natural_scroll = true },
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },
})

-- Snappy springy animations
hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })
hl.curve("linear",       { type = "bezier", points = { {0, 0},    {1, 1} } })
hl.curve("almostLinear", { type = "bezier", points = { {0.5, 0.5}, {0.75, 1} } })
hl.curve("easy",         { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

hl.animation({ leaf = "global",     enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",     enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",    enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 4.1,  spring = "easy", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fade",       enabled = true, speed = 3,    bezier = "almostLinear" })
hl.animation({ leaf = "layersIn",   enabled = true, speed = 4,    bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "layersOut",  enabled = true, speed = 1.5,  bezier = "linear", style = "slide" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2.5,  bezier = "easeOutQuint", style = "slide" })

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

---------------------------------------------------------------- Rules
-- Blur behind the bar, launcher and sidebar so they look like frosted glass
for _, ns in ipairs({ "waybar", "rofi", "swaync-control-center", "swaync-notification-window" }) do
    hl.layer_rule({
        name = "glass-" .. ns,
        match = { namespace = "^" .. ns .. "$" },
        blur = true,
        ignore_alpha = 0.3,
    })
end

hl.window_rule({
    name = "suppress-maximize",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Keep things you read or watch fully solid
hl.window_rule({
    name = "solid-apps",
    match = { class = "^(firefox|org.gnome.Loupe|org.gnome.Papers|mpv)$" },
    opacity = "1.0 override 1.0 override",
})

-- Small settings windows float in the middle
hl.window_rule({
    name = "float-utilities",
    match = { class = "^(org.pulseaudio.pavucontrol|.*blueman-manager.*|nm-connection-editor|org.gnome.Calculator)$" },
    float = true,
    center = true,
})

---------------------------------------------------------------- Keybinds
-- Apps
hl.bind(mod .. " + Return", hl.dsp.exec_cmd("kitty"))
hl.bind(mod .. " + Space",  hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mod .. " + E",      hl.dsp.exec_cmd("nautilus"))
hl.bind(mod .. " + B",      hl.dsp.exec_cmd("firefox"))
hl.bind(mod .. " + O",      hl.dsp.exec_cmd("obsidian"))

-- Desktop
hl.bind(mod .. " + N",      hl.dsp.exec_cmd("swaync-client -t -sw"))          -- sidebar
hl.bind(mod .. " + W",      hl.dsp.exec_cmd(scripts .. "wallpaper.sh"))       -- wallpaper + recolor
hl.bind(mod .. " + Escape", hl.dsp.exec_cmd(scripts .. "powermenu.sh"))       -- power menu
hl.bind(mod .. " + V",      hl.dsp.exec_cmd("cliphist list | rofi -dmenu -p Clipboard | cliphist decode | wl-copy"))
hl.bind(mod .. " + C",      hl.dsp.exec_cmd("hyprpicker -a"))                 -- color picker
hl.bind(mod .. " + L",      hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))

-- Windows
hl.bind(mod .. " + Q",         hl.dsp.window.close())
hl.bind(mod .. " + F",         hl.dsp.window.fullscreen())
hl.bind(mod .. " + T",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + J",         hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + SHIFT + M", hl.dsp.exit())

hl.bind(mod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + down",  hl.dsp.focus({ direction = "down" }))

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Workspaces 1-9
for i = 1, 9 do
    hl.bind(mod .. " + " .. i,         hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Screenshots
hl.bind("Print",         hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("hyprshot -m output"))

-- Laptop keys
local held = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), held)
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), held)
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set 5%+"), held)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), held)
hl.bind("XF86AudioPlay",         hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext",         hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev",         hl.dsp.exec_cmd("playerctl previous"), { locked = true })

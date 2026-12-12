-- ################
-- ### MONITORS ###
-- ################

hl.monitor({ output = "DP-2", mode = "3840x2160@144", position = "0x0",    scale = 2, vrr = 2 })
hl.monitor({ output = "DP-1", mode = "3840x2160@144", position = "1920x0", scale = 2, vrr = 2 })

-- ###################
-- ### MY PROGRAMS ###
-- ###################

local terminal = "kitty"
local mainMod  = "SUPER"

-- #####################
-- ### STARTUP APPS  ###
-- #####################

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Classic 24")
    hl.exec_cmd("waybar")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("swaync")
    -- docker with GUI applications (Gazebo etc)
    hl.exec_cmd("xhost +local:docker")
end)

-- #############################
-- ### ENVIRONMENT VARIABLES ###
-- #############################

-- NVIDIA
hl.env("LIBVA_DRIVER_NAME",          "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME",  "nvidia")
hl.env("GBM_BACKEND",                "nvidia-drm")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

-- Wayland toolkits
hl.env("GDK_BACKEND",                    "wayland,x11,*")
hl.env("QT_QPA_PLATFORM",               "wayland;xcb")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("SDL_VIDEODRIVER",               "wayland")

-- XDG
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE",    "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Cursor
hl.env("XCURSOR_THEME",    "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE",     "24")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("HYPRCURSOR_SIZE",  "24")

-- Spotify fix
hl.env("GDK_SCALE", "2")

-- Icon Theme
hl.env("GTK_THEME", "Adwaita:dark")

-- Screenshots
hl.env("XDG_PICTURES_DIR", os.getenv("HOME") .. "/Pictures")

-- Rust
hl.env("PATH", os.getenv("PATH") .. ":/home/wiki/.cargo/bin")

-- #####################
-- ### LOOK AND FEEL ###
-- #####################

hl.config({
    general = {
        gaps_in      = 5,
        gaps_out     = 10,
        border_size  = 2,
        ["col.active_border"]   = "rgba(f38ba8ff)",
        ["col.inactive_border"] = "rgba(595959aa)",
        layout           = "dwindle",
        resize_on_border = true,
    },

    decoration = {
        rounding         = 10,
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        blur = {
            enabled           = true,
            size              = 8,
            passes            = 2,
            new_optimizations = true,
        },

        shadow = {
            enabled      = true,
            range        = 8,
            render_power = 3,
            color        = "rgba(1a1a1aee)",
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
        smart_split    = false,
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        vrr                     = 0,
    },

    input = {
        kb_layout    = "pl",
        follow_mouse = 1,
        sensitivity  = 0,
        accel_profile = "flat",
    },

    cursor = {
        no_hardware_cursors = 0,
    },

    xwayland = {
        force_zero_scaling = true,
    },
})

-- ####################
-- ### ANIMATIONS   ###
-- ####################

hl.curve("easeOut", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })
hl.curve("linear",  { type = "bezier", points = { {0.0, 0.0},  {1.0, 1.0}  } })
hl.curve("overshot", { type = "bezier", points = { {0.13, 0.99}, {0.29, 1.1} } })

hl.animation({ leaf = "windows",     enabled = true,  speed = 4,  bezier = "easeOut", style = "slide" })
hl.animation({ leaf = "windowsOut",  enabled = true,  speed = 4,  bezier = "easeOut", style = "slide" })
hl.animation({ leaf = "border",      enabled = true,  speed = 20, bezier = "easeOut" })
hl.animation({ leaf = "borderangle", enabled = false })
hl.animation({ leaf = "fade",        enabled = true,  speed = 4,  bezier = "easeOut" })
hl.animation({ leaf = "workspaces",  enabled = true,  speed = 5,  bezier = "overshot", style = "slide" })

-- ####################
-- ### SMART GAPS   ###
-- ####################

hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, rounding    = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]"   }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]"   }, rounding    = 0 })

hl.workspace_rule({ workspace = "1", monitor = "DP-2", default = true })
hl.workspace_rule({ workspace = "5", monitor = "DP-1", default = true })

-- #####################
-- ### WINDOW RULES  ###
-- #####################

-- JetBrains fix
hl.window_rule({ match = { xwayland = true }, no_initial_focus = true })

-- Ignore maximize requests from apps (e.g. kitty 0.49+ restoring a saved maximized state)
hl.window_rule({ name = "suppress-maximize-events", match = { class = ".*" }, suppress_event = "maximize" })

-- ####################
-- ### KEYBINDINGS  ###
-- ####################

-- Terminal
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))

-- Close window
hl.bind(mainMod .. " + C", hl.dsp.window.close())

-- Exit Hyprland
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exit())

-- Fullscreen
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Move focus
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "d" }))

-- Also with vim keys
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "d" }))

-- Move windows
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "d" }))

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d" }))

-- Switch workspaces
hl.bind(mainMod .. " + 1", hl.dsp.focus({ workspace = 1  }))
hl.bind(mainMod .. " + 2", hl.dsp.focus({ workspace = 2  }))
hl.bind(mainMod .. " + 3", hl.dsp.focus({ workspace = 3  }))
hl.bind(mainMod .. " + 4", hl.dsp.focus({ workspace = 4  }))
hl.bind(mainMod .. " + 5", hl.dsp.focus({ workspace = 5  }))
hl.bind(mainMod .. " + 6", hl.dsp.focus({ workspace = 6  }))
hl.bind(mainMod .. " + 7", hl.dsp.focus({ workspace = 7  }))
hl.bind(mainMod .. " + 8", hl.dsp.focus({ workspace = 8  }))
hl.bind(mainMod .. " + 9", hl.dsp.focus({ workspace = 9  }))
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))

-- Move window to workspace
hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1  }))
hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2  }))
hl.bind(mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3  }))
hl.bind(mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4  }))
hl.bind(mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5  }))
hl.bind(mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6  }))
hl.bind(mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7  }))
hl.bind(mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8  }))
hl.bind(mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9  }))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

-- Scroll through workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize with mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Enter resize mode
hl.bind(mainMod .. " + F2", hl.dsp.submap("resize"))

hl.define_submap("resize", function()
    -- Resize with arrow keys (repeatable - hold to keep resizing)
    hl.bind("right", hl.dsp.window.resize({ x = 30,  y = 0,   relative = true }), { repeating = true })
    hl.bind("left",  hl.dsp.window.resize({ x = -30, y = 0,   relative = true }), { repeating = true })
    hl.bind("up",    hl.dsp.window.resize({ x = 0,   y = -30, relative = true }), { repeating = true })
    hl.bind("down",  hl.dsp.window.resize({ x = 0,   y = 30,  relative = true }), { repeating = true })

    -- Same with vim keys
    hl.bind("l", hl.dsp.window.resize({ x = 30,  y = 0,   relative = true }), { repeating = true })
    hl.bind("h", hl.dsp.window.resize({ x = -30, y = 0,   relative = true }), { repeating = true })
    hl.bind("k", hl.dsp.window.resize({ x = 0,   y = -30, relative = true }), { repeating = true })
    hl.bind("j", hl.dsp.window.resize({ x = 0,   y = 30,  relative = true }), { repeating = true })

    -- Exit resize mode
    hl.bind("escape", hl.dsp.submap("reset"))
    hl.bind("return", hl.dsp.submap("reset"))
end)

-- Volume keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),        { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),        { repeating = true, locked = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),       { locked = true })
hl.bind("XF86AudioPlay",        hl.dsp.exec_cmd("playerctl play-pause"),                            { locked = true })
hl.bind("XF86AudioPrev",        hl.dsp.exec_cmd("playerctl previous"),                              { locked = true })
hl.bind("XF86AudioNext",        hl.dsp.exec_cmd("playerctl next"),                                  { locked = true })

-- Rofi audio switcher
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("~/.config/hypr/scripts/audio-switcher.sh"))

-- App launcher
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("rofi -show drun -theme ~/.config/rofi/launcher.rasi -show-icons"))

-- Window switcher
hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd("rofi -show window -theme ~/.config/rofi/launcher.rasi"))
hl.bind(mainMod .. " + V",   hl.dsp.exec_cmd('cliphist list | rofi -dmenu -display-columns 2 -p "Clipboard" -theme ~/.config/rofi/launcher.rasi | cliphist decode | wl-copy'))

-- Screenshots
hl.bind(mainMod .. " + S",        hl.dsp.exec_cmd("grimblast --freeze copy area"))
hl.bind(mainMod .. " + CTRL + S", hl.dsp.exec_cmd('grimblast --freeze copysave area ~/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png'))

-- Notification center
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("swaync-client -t"))

-- Change layout horizontal<->vertical
hl.bind(mainMod .. " + T", hl.dsp.layout("togglesplit"))

-- Lock screen
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("hyprlock"))

-- Pomodoro
hl.bind("SUPER + F1",         hl.dsp.exec_cmd("pomodoro-cli start --duration 25m --notify"))
hl.bind("SUPER + SHIFT + F1", hl.dsp.exec_cmd("pomodoro-cli start --add 5m --notify"))

-- Remove select from clipboard history
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd('cliphist list | rofi -dmenu -display-columns 2 -p "Delete Clip" -theme ~/.config/rofi/launcher.rasi | cliphist delete'))

-- Remove first from clipboard history
hl.bind(mainMod .. " + Delete", hl.dsp.exec_cmd("cliphist list | head -1 | cliphist delete"))

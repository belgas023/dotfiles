--  _   _                  _                 _    ____             __ _
-- | | | |_   _ _ __  _ __| | __ _ _ __   __| |  / ___|___  _ __  / _(_) __ _
-- | |_| | | | | '_ \| '__| |/ _` | '_ \ / _` | | |   / _ \| '_ \| |_| |/ _` |
-- |  _  | |_| | |_) | |  | | (_| | | | | (_| | | |__| (_) | | | |  _| | (_| |
-- |_| |_|\__, | .__/|_|  |_|\__,_|_| |_|\__,_|  \____\___/|_| |_|_| |_|\__, |
--        |___/|_|                                                      |___/ 


------------------
---- MONITORS ----
------------------

hl.monitor({
    output   = "",
    mode     = "1920x1080@165",
    position = "auto",
	scale    = '0.83',
})


---------------------
---- MY PROGRAMS ----
---------------------

local terminal      = "kitty"
local quickTerminal = "kitty --class quickTerminal"
local menu          = "fuzzel"
local browser       = "firefox"
local volume        = "pavucontrol"

local screenShot    = "slurp | grim -g - - | wl-copy"
local lastImage     = "last-image.sh"
local wall          = "~/.local/bin/wallPicker.sh"
local traduction    = "~/.local/bin/fuzzel-translate.sh" -- en -> fr
local traductionFr  = "~/.local/bin/fuzzel-translate-fr.sh" -- fr -> en
local autoclicker   = "~/.local/bin/autoclicker.sh" 


-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function () 
 hl.exec_cmd("hyprctl setcursors Colloid-Pastel-cursors-dark 34") 
 hl.exec_cmd("awww-daemon & waybar & wlsunset -l 48.8 -L 2.3") 

 hl.exec_cmd("kitty -e tmux new -s main ",                { workspace = "1 silent" }) 
 hl.exec_cmd("firefox",                                   { workspace = "2 silent" }) 
 hl.exec_cmd("pavucontrol",                               { workspace = "special:volume silent" }) 
 hl.exec_cmd("kitty --class music-player -e cmus",        { workspace = "special:volume silent" }) 
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Colloid-Dracula-cursors-dark")
hl.env("HYPRCURSOR_SIZE", "34")
hl.env("GTK_THEME", "Adwaita:dark")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")

hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 3,
        gaps_out = 5,-- 20

        border_size = 1,

        col = {
            active_border   = { 
				colors = {"rgba(7b7b7bee)", "rgba(7b7b7bee)"}, angle = 45
			},
            inactive_border = "rgba(00000000)",
        },

        layout = "scrolling",
    },

    decoration = {
        rounding       = 0, -- 5

        active_opacity   = 1,
        inactive_opacity = 0.9,

        shadow = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 5,
            passes    = 4,
            vibrancy  = 0.1696,
			new_optimizations = true,
        },
    },

    animations = {
        enabled = true, -- please :)
    },
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 2, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 2, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 1,    spring = "easy",         style = "popin 90%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1,    bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "windowsMove",   enabled = true,  speed = 2   , bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.7,  bezier = "easeOutQuint", style = "slidevert" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.7,  bezier = "easeOutQuint", style = "slidevert" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 2,    bezier = "quick" })

-- layout config
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
    master = {
        new_status = "master",
    },
    scrolling = {
        fullscreen_on_one_column = true,
		column_width = 0.5,
		direction = 'right',
    },
})

----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = 0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = true, -- If true disables the random hyprland logo / anime girl background. :(
    },
	xwayland = {
		force_zero_scaling = true,
	},
})

---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "fr",

		repeat_delay = 230,
		repeat_rate = 35,

        follow_mouse = 1,

        sensitivity = -0.3, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = true,
        },
    },
	cursor = {
		hide_on_touch = false,
		inactive_timeout = 0,

	}
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "ALT" 

local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())

hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + O", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.workspace.toggle_special("special:quickTerminal"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd(quickTerminal))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd(screenShot))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(lastImage))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(wall))
hl.bind(mainMod .. " + H", hl.dsp.exec_cmd(autoclicker))

hl.bind(mainMod .. " + D", function()
    local width = hl.get_active_window().size.x

    if width >= 1800 then
        hl.dispatch(hl.dsp.layout("colresize 0.5"))
    else
        hl.dispatch(hl.dsp.layout("colresize 1.0"))
    end
end)

-- special workspaces toggle
hl.bind(mainMod .. " + V", hl.dsp.workspace.toggle_special("volume"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(volume, { workspace = "special:volume silent"}))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("steam"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:steam" }))

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(traduction))
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(traductionFr))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + h",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j",  hl.dsp.focus({ direction = "down" }))

-- swap windows
hl.bind(mainMod .. " + SHIFT+ h",  hl.dsp.window.swap({ direction = "left"  }))
hl.bind(mainMod .. " + SHIFT+ l",  hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT+ k",  hl.dsp.window.swap({ direction = "up"    }))
hl.bind(mainMod .. " + SHIFT+ j",  hl.dsp.window.swap({ direction = "down"  }))

-- resize window
-- hl.bind(mainMod .. " + CONTROL + h",  hl.dsp.window.resize({x = -10, y = 0, relative = false}), {repeating = true})
-- hl.bind(mainMod .. " + CONTROL + l",  hl.dsp.window.resize({x = 10, y = 0, relative = false}), {repeating = true})
-- hl.bind(mainMod .. " + CONTROL + k",  hl.dsp.window.resize({x = 0, y = -10, relative = false}), {repeating = true})
-- hl.bind(mainMod .. " + CONTROL + j",  hl.dsp.window.resize({x = 0, y = 10, relative = false}), {repeating = true})

-- Switch workspaces with mainMod + [0-9]
hl.bind(mainMod .. " + ampersand",  hl.dsp.focus({ workspace = 1}))
hl.bind(mainMod .. " + eacute",     hl.dsp.focus({ workspace = 2}))
hl.bind(mainMod .. " + quotedbl",   hl.dsp.focus({ workspace = 3}))
hl.bind(mainMod .. " + apostrophe", hl.dsp.focus({ workspace = 4}))
hl.bind(mainMod .. " + parenleft",  hl.dsp.focus({ workspace = 5}))
hl.bind(mainMod .. " + minus",      hl.dsp.focus({ workspace = 6}))
hl.bind(mainMod .. " + egrave",     hl.dsp.focus({ workspace = 7}))
hl.bind(mainMod .. " + underscore", hl.dsp.focus({ workspace = 8}))
hl.bind(mainMod .. " + ccedilla",   hl.dsp.focus({ workspace = 9}))
hl.bind(mainMod .. " + agrave",     hl.dsp.focus({ workspace = 10}))

-- Move active window to a workspace with mainMod + SHIFT + [0-9]
hl.bind(mainMod .. " + SHIFT + ampersand",  hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + SHIFT + eacute",     hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + SHIFT + quotedbl",   hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + SHIFT + apostrophe", hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + SHIFT + parenleft",  hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + SHIFT + minus",      hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + SHIFT + egrave",     hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + SHIFT + underscore", hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + SHIFT + ccedilla",   hl.dsp.window.move({ workspace = 9 }))
hl.bind(mainMod .. " + SHIFT + agrave",     hl.dsp.window.move({ workspace = 10 }))


-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
	name = "floating prism launcher",
	match = {class = "org.prismlauncher.PrismLauncher"},
    float = true,
	size = {1000, 650},
})

-- idiot de vaxry qui ne met des window rule que pour 'no_blur' et pas juste 'blur'
-- donc dje suis obligé de faire du regex et no blur tout sauf ce que je veux blur...
-- Et en plus il utilise pas le regex de base donc je dois mettre cette atrocité en title
hl.window_rule({
	name = "blur when in nvim",
	match = {title = '^([^n].*|n[^v].*|nv[^i].*|nvi[^m].*|nvim.+)$'},
	no_blur = true
})

hl.window_rule({
	name = "floating lutris",
	match = {class = "net.lutris.Lutris"},
    float = true,
})

hl.window_rule({
	name = "floating for  screen sharing",
	match = {class = "hyprland-share-picker"},
    float = true,
})

hl.window_rule({
	name = "discord on workspace 3",
	match = {class = "discord"},
	workspace = 3,
})

hl.window_rule({
	name = "floating volume controller",
	match = {class = "org.pulseaudio.pavucontrol"},
    -- float = true,
	-- workspace = "special:volume",
	center = true,
	size = {1000, 650},
})


hl.window_rule({
	name = "steam",
	match = {title = "Steam"},
    workspace = "special:steam",
	size = {1996,1152},
	pseudo = true,
	opacity = "1 override "
})

hl.window_rule({
	name = "rule-for-music-player",
	match = {class = "music-player"},
    -- float = true,
	-- workspace = "special:volume",
	move = {57,77},
	size = {1041,1197},
	no_blur = true,

})

hl.window_rule({
	name = "floating steam friend list",
	match = {title = "Friends List"},
    float = true,
	size = {320, 750},
})

hl.window_rule({
	name = "no opacity for firefox",
	match = {class = "firefox"},
	opacity = "1 override",
})

hl.window_rule({
	name = "opacity for kitty",
	match = {initial_title = "kitty"},
	opacity = "0.9 override",
})

hl.window_rule({
	name = "no opacity for discord",
	match = {class = "discord"},
	opacity = "1 override",
})

hl.window_rule({
	name = "size sioyek",
	match = {class = "sioyek"},
	scrolling_width = 0.5,
})

hl.window_rule({
	name = "size obsidian",
	match = {class = "md.obsidian.Obsidian"},
	scrolling_width = 0.5,
	size = {1489,1148}
})

hl.window_rule({
	name = "framebuffer mini renderer project",
	match = {class = "tga-framebuffer-project"},
	float = true,
	size = {200, 200},
	move = {1302,245};
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name  = "tt",
    match = { class = "tt" },
    float = true,
	size = {1100, 269},
	move = {602,  531},
})

hl.window_rule({
    name  = "tt",
    match = { class = "last" },
    float = true,
})

hl.window_rule({
    name  = "quickTerminal",
    match = { class = "quickTerminal" },
    float = true,
	size = {1197,749}
})

hl.window_rule({
    name  = "portal gtk",
    match = { class = "xdg-desktop-portal-gtk" },
	size = {1095,803}
})

---------------------
-- workspace rules --
---------------------

hl.workspace_rule({
	workspace = "special:volume",
	layout = "dwindle",
})

hl.workspace_rule({
	workspace = "special:steam",
	layout = "dwindle",
})

---------------------
-- boring settings --
---------------------

hl.config({
	render = {
		cm_auto_hdr = 0,
	}
})

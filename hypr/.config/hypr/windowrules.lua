hl.window_rule({
	name = "Border color fullscreen",
	match = {
		fullscreen_state_internal = 1, -- If maximized
	},
	border_color = "rgba(6c6f85ff)",
    border_size = 3;
})

hl.window_rule({
	name = "No float file-picker",
	match = {
	class = "org.freedesktop.impl.portal.desktop.kde"
	},
	float = false
})

hl.layer_rule({
	name = "Disable rofi animations",
	match = {
		namespace = "rofi",
	},
	no_anim = true
})

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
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

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

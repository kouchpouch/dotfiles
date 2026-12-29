-- Counter-Strike 2 Vulcan Fix. This allows Counter-Strike 2 to be ran at a 
-- different than native resolution/aspect ratio. I use this to play the game
-- with a 4:3 aspect ratio stretched onto a 16:9 display. 
-- This requires the hyprland plugin to be installed, see their documentation 
-- for more details.

-- Steam launch options:
-- SDL_VIDEO_DRIVER=wayland %command%
-- Go into game and set your desired resolution with "FULLSCREEN WINDOWED"
function Setup_vkfix()
    if hl.plugin.csgo_vulkan_fix ~= nil then
        hl.plugin.csgo_vulkan_fix.vkfix_app({ app = "SDL Application", w = 1920, h = 1440 })
        hl.config({
            plugin = {
                csgo_vulkan_fix = {
                    fix_mouse = true
                }
            }
        })
    end
end

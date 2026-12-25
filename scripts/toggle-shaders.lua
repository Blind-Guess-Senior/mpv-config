-- Toggle the active GLSL shader list without losing the current profile's list.
local saved_shaders = nil

local function shader_list()
    return mp.get_property_native("glsl-shaders") or {}
end

local function clear_shaders()
    local current = shader_list()
    if #current > 0 then
        saved_shaders = current
    end
    mp.set_property_native("glsl-shaders", {})
end

local function toggle_shaders()
    local current = shader_list()
    if #current > 0 then
        saved_shaders = current
        mp.set_property_native("glsl-shaders", {})
    elseif saved_shaders and #saved_shaders > 0 then
        mp.set_property_native("glsl-shaders", saved_shaders)
    end
end

mp.register_script_message("clear-shaders", clear_shaders)
mp.register_script_message("toggle-shaders", toggle_shaders)

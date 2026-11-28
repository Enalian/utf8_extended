local function tableAdd(target, source)
    target = target or {}
    for k, v in pairs(source or {}) do
        if target[k] == nil then target[k] = v end
    end

    return target
end

if SERVER then
    local u8 = include("utf8_lib/init.lua")
    u8.config = {
        base_dir = "utf8_lib/",
        conversion = {
            uc_lc = utf8_uc_lc,
            lc_uc = utf8_lc_uc
        },
    }
    u8:init()

    utf8 = tableAdd(utf8, u8 or {})

    AddCSLuaFile("utf8_lib/init.lua")
    MsgC(Color(0, 255, 0), "[utf8] extended by Enalian loaded!\n")
else
    local u8 = include("utf8_lib/init.lua")
    u8.config = {
        base_dir = "utf8_lib/",
        conversion = {
            uc_lc = utf8_uc_lc,
            lc_uc = utf8_lc_uc
        },
    }
    u8:init()

    utf8 = tableAdd(utf8, u8 or {})
end

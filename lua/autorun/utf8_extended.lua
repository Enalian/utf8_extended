local function tableAdd( target, source )
    target = target or {}
    for k, v in pairs(source or {}) do
        if target[k] == nil then target[k] = v end
    end

    return target
end

if SERVER then
    local u8 = include("utf8_lib/utf8.lua")
    utf8 = tableAdd(utf8, u8 or {})

    AddCSLuaFile("utf8_lib/utf8.lua")
    MsgC(Color(0, 255, 0), "[utf8] extended by Enalian loaded!\n")
else
    local u8 = include("utf8_lib/utf8.lua")
    utf8 = tableAdd(utf8, u8 or {})
end
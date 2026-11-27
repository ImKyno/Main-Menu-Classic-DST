local _G = GLOBAL

local INIT_MAIN_MISC =
{
    "tuning",
    "assets",
}

for _, v in pairs(INIT_MAIN_MISC) do
    modimport("main/misc/cmm_"..v)
end
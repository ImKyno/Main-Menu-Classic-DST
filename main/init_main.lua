local _G = GLOBAL

local INIT_MAIN_MISC =
{
    "tuning",
}

for _, v in pairs(INIT_MAIN_MISC) do
    modimport("main/misc/cmm_"..v)
end
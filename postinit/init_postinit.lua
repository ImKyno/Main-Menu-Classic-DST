local _G = GLOBAL

local INIT_POSTINIT_MISC =
{
    "playerhistory",
}

local INIT_POSTINIT_SCREENS =
{
    "mainscreen",
}

for _, v in pairs(INIT_POSTINIT_MISC) do
    modimport("postinit/cmm_"..v)
end

for _, v in pairs(INIT_POSTINIT_SCREENS) do
    modimport("postinit/screens/"..v)
end
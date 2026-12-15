local _, addonTable = ...
local Shaman = addonTable.Shaman
local MaxDps = _G.MaxDps
if not MaxDps then return end

local Enhancement = {}

function Shaman:Enhancement()
    local isTotemSecret = C_Secrets.ShouldTotemSlotBeSecret
    if (not MaxDps.IsTotemActive(8075)) and not MaxDps.IsSpellOnCooldown(8075, true) then return 8075 end --  Strength of Earth Totem
    if (not MaxDps.IsTotemActive(8512)) and not MaxDps.IsSpellOnCooldown(8512, true) then return 8512 end --  Windfury Totem
    if (not MaxDps.IsTotemActive(8512) and not MaxDps.IsTotemActive(8835)) and not MaxDps.IsSpellOnCooldown(8835, true) then return 8835 end --  Grace of Air Totem
    if (not MaxDps.IsTotemActive(3599)) and not MaxDps.IsSpellOnCooldown(3599, true) then return 3599 end --  Searing Totem
    if not MaxDps.IsSpellOnCooldown(17364, true) then return 17364 end --  Stormstrike
    if ((MaxDps.Stacks("player", 408505, "HELPFUL") >= 5)) and not MaxDps.IsSpellOnCooldown(403, true) then return 403 end --  Lightning Bolt
    if (not MaxDps.IsTrackedAuraActive(8050)) and not MaxDps.IsSpellOnCooldown(8050, true) then return 8050 end --  Flame Shock
    --if not MaxDps.IsSpellOnCooldown(8042, true) then return 8042 end --  Earth Shock
end

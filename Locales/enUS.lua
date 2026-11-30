-- Locale table. Missing keys fall back to the key itself (English), so other
-- locales only need to override the strings they translate: L["key"] = "value".
local _, BW = ...
BW.L = BW.L or setmetatable({}, { __index = function(_, k) return k end })
local L = BW.L

-- Template of every translatable key, for translators (enUS maps each to itself).
for _, k in ipairs({
    "Auction (Home)", "Auction (Blackwater)",
}) do
    L[k] = k
end

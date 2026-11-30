local _, BW = ...
local L = BW.L
local Tooltip = Auctionator.Tooltip

-- Auctionator's "Auction" line on item tooltips becomes two: "Auction (Home)" with its own price, and
-- "Auction (Blackwater)" with the one this addon keeps. Auctionator's other lines (vendor, mean, age, disenchant) and
-- its switches for them are untouched; the age and mean are the home price's.

-- The item of the tooltip being built. Auctionator's line gets only the home price, so its database keys and count
-- are noted on the way in.
local keys, count
local ShowTipWithPricingDBKey = Tooltip.ShowTipWithPricingDBKey
function Tooltip.ShowTipWithPricingDBKey(tip, dbKeys, itemLink, itemCount, ...)
    keys, count = dbKeys, itemCount
    return ShowTipWithPricingDBKey(tip, dbKeys, itemLink, itemCount, ...)
end

local function AddLine(tip, label, price)
    local text = price and Auctionator.Utilities.CreatePaddedMoneyString(price) or Auctionator.Locales.Apply("UNKNOWN") .. "  "
    tip:AddDoubleLine(label, WHITE_FONT_COLOR:WrapTextInColorCode(text))
end

-- Replaces Auctionator's own. `auctionPrice` is already the stack's when `countString` says so (Shift, or its
-- setting the other way round); the Blackwater price is multiplied the same way.
function Tooltip.AddAuctionTip(tip, auctionPrice, countString, cannotAuction)
    if cannotAuction or not Auctionator.Config.Get(Auctionator.Config.Options.AUCTION_TOOLTIPS) then return end
    local blackwater = BW.Database():GetFirstPrice(keys)
    if blackwater and countString ~= "" then blackwater = blackwater * count end
    AddLine(tip, L["Auction (Home)"] .. countString, auctionPrice)
    AddLine(tip, L["Auction (Blackwater)"] .. countString, blackwater)
end

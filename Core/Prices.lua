local _, BW = ...

-- Home and Blackwater auction prices kept apart. Auctionator keeps one price per item for the whole faction, so a
-- search at the Blackwater (neutral) auction house would replace the price from your faction's. While the Blackwater
-- one is open, every price Auctionator saves goes into this addon's own store, and Auctionator's database is left
-- alone: its prices, and what other addons read from it, are always the home ones.
--
-- BlackwaterForeverDB.prices is a price table as Auctionator keeps its own (by its database keys, with each item's
-- price history), read and written through a second database object of Auctionator's. One table: there is one
-- Blackwater auction house.

-- The auction house open now, or the last one opened: prices of a full scan are still saved after the window closes.
-- A faction's auctioneers are of the player's faction group; the Blackwater ones are of none.
local atBlackwater = false
local events = CreateFrame("Frame")
events:RegisterEvent("AUCTION_HOUSE_SHOW")
events:SetScript("OnEvent", function()
    atBlackwater = UnitFactionGroup("npc") ~= UnitFactionGroup("player")
end)

-- The Blackwater prices as an Auctionator database: GetPrice, GetFirstPrice, GetPriceAge and the rest of its mixin.
-- Made on first use, which is after login: Auctionator's settings and the saved prices are loaded by then.
local database
function BW.Database()
    if not database then
        BlackwaterForeverDB = BlackwaterForeverDB or { prices = {} }
        database = CreateAndInitFromMixin(Auctionator.DatabaseMixin, BlackwaterForeverDB.prices)
    end
    return database
end

-- Every price Auctionator saves goes through its database's SetPrice, which is not part of its API. Its database
-- copies SetPrice from this mixin when it is created at login, after this file has loaded.
local SetPrice = Auctionator.DatabaseMixin.SetPrice
function Auctionator.DatabaseMixin:SetPrice(...)
    if atBlackwater and self == Auctionator.Database then
        return SetPrice(BW.Database(), ...)
    end
    return SetPrice(self, ...)
end

---------------------------------------------------------------------------
-- For other addons
---------------------------------------------------------------------------
BlackwaterForever = {}

-- The last price seen at the Blackwater auction house for a plain item, in copper; nil when never seen there.
function BlackwaterForever.GetPrice(itemID)
    return BW.Database():GetPrice(tostring(itemID))
end

-- Whether prices are being saved as Blackwater ones: its auction house is open, or was the last one opened.
function BlackwaterForever.AtBlackwater()
    return atBlackwater
end

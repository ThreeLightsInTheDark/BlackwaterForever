# Blackwater Forever

An addon for **WoW: Forever** that keeps [Auctionator](https://www.curseforge.com/wow/addons/auctionator)'s prices
for your faction's auction house and the Blackwater (neutral) auction house apart.

Auctionator keeps one price per item, so a search or scan at the Blackwater auction house replaces the price from
your faction's, and the other way round. With Blackwater Forever:

- Prices Auctionator sees at the Blackwater auction house are kept by this addon and never reach Auctionator's own
  database. Auctionator's price is always your faction's, for Auctionator itself and for every addon that reads its
  prices.
- Auctionator's "Auction" line on item tooltips becomes two, **Auction (Home)** and **Auction (Blackwater)**, each
  with "unknown" until the item has been seen there. Stack prices on Shift work for both.

Auctionator's tooltip settings still apply: turning off its auction price hides both lines. The auction age and mean
price lines are the home price's.

There is nothing to set up. Blackwater prices are saved in `BlackwaterForeverDB`.

## For other addons

- `BlackwaterForever.GetPrice(itemID)`: the last price seen at the Blackwater auction house, in copper, or nil.
- `BlackwaterForever.AtBlackwater()`: whether prices are being saved as Blackwater ones right now.

## Development

`python3 tools/check.py` checks the code offline; `./deploy.sh` copies the addon into the AddOns folder listed in
`.addons-path`. Both are copies from the ThreeLightsLib repository.

Licensed GPL-3.0-only.

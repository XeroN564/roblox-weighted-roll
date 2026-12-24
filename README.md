# roblox-weighted-roll

Weighted random picks for eggs, crates and spawns. The same list drives both the roll and the odds panel, so the odds players see are the real ones.

Taken from my Roblox game *Steal a Hero Girl*.

## Usage

```lua
local Roll = require(path.to.Roll)

local pets = {
	{ id = "Common", weight = 70 },
	{ id = "Rare", weight = 25 },
	{ id = "Legendary", weight = 5 },
}

local id = Roll.pick(pets, Random.new():NextNumber()) -- roll on the server
local odds = Roll.odds(pets) -- { { id = "Common", percent = 70 }, ... }
```

## Test

Runs without Roblox Studio, using [Lune](https://github.com/lune-org/lune):

```bash
aftman install
lune run test
```

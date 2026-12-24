--!strict
local Roll = require("../src/Roll")

local entries = {
	{ id = "Common", weight = 70 },
	{ id = "Rare", weight = 25 },
	{ id = "Never", weight = 0 },
	{ id = "Legendary", weight = 5 },
}

return {
	["picks by cumulative weight"] = function()
		assert(Roll.pick(entries, 0) == "Common")
		assert(Roll.pick(entries, 0.699) == "Common")
		assert(Roll.pick(entries, 0.7) == "Rare")
		assert(Roll.pick(entries, 0.95) == "Legendary")
	end,

	["out of range rolls still pick a valid entry"] = function()
		assert(Roll.pick(entries, -1) == "Common")
		assert(Roll.pick(entries, 1) == "Legendary")
	end,

	["empty or zero-weight lists pick nothing"] = function()
		assert(Roll.pick({}, 0.5) == nil)
		assert(Roll.pick({ { id = "Never", weight = 0 } }, 0.5) == nil)
	end,

	["shown odds sum to 100 and skip zero weights"] = function()
		local sum = 0
		for _, odd in Roll.odds(entries) do
			assert(odd.id ~= "Never")
			sum += odd.percent
		end
		assert(math.abs(sum - 100) < 1e-9)
	end,
}

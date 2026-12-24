--!strict
-- Roll - weighted picks. The SAME entry list feeds both the roll and the odds
-- panel, so what players are shown is exactly what they get.

export type Entry = { id: string, weight: number }

local Roll = {}

function Roll.total(entries: { Entry }): number
	local sum = 0
	for _, e in entries do
		if e.weight > 0 then
			sum += e.weight
		end
	end
	return sum
end

--- Pick an id. `r` is a uniform number in [0, 1) supplied by the caller, so the
--- rule stays pure and testable. Returns nil when nothing can be picked.
function Roll.pick(entries: { Entry }, r: number): string?
	local total = Roll.total(entries)
	if total <= 0 then
		return nil
	end
	local target = math.clamp(r, 0, 1) * total
	local acc = 0
	local last: string? = nil
	for _, e in entries do
		if e.weight > 0 then
			acc += e.weight
			last = e.id
			if target < acc then
				return e.id
			end
		end
	end
	return last
end

--- Percent chance per id, summing to 100 (zero-weight entries are left out).
function Roll.odds(entries: { Entry }): { { id: string, percent: number } }
	local total = Roll.total(entries)
	local out = {}
	if total <= 0 then
		return out
	end
	for _, e in entries do
		if e.weight > 0 then
			table.insert(out, { id = e.id, percent = e.weight / total * 100 })
		end
	end
	return out
end

return Roll

namespace FerryToll

/-- Returns whether a crossing of `hours` hours is longer than 3 hours. -/
def isLongCrossing (hours : Nat) : Bool := hours > 3

/-- Returns the price of one hour, for a crossing of `hours` hours. -/
def hourlyRate (hours : Nat) : Nat :=
  if hours ≤ 2 then 4
  else if hours ≤ 5 then 3
  else 2

/-- Returns the toll for a crossing.
   Arguments:
   1. `hours`: how many hours the crossing takes
   2. `atNight`: whether the crossing is at night
-/
def toll (hours : Nat) (atNight : Bool) : Nat :=
  hours * hourlyRate hours + if atNight then 5 else 0

/-- Returns the toll for a crossing, but never more than 20 silver.
   Arguments:
   1. `hours`: how many hours the crossing takes
   2. `atNight`: whether the crossing is at night
-/
def cappedToll (hours : Nat) (atNight : Bool) : Nat :=
  min 20 (toll hours atNight)

end FerryToll

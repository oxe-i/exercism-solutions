namespace EliudsEggs

def eggCount : Nat -> (acc : Nat := 0) -> Nat
  | 0        , acc => acc
  | x@(y + 1), acc => eggCount (x &&& y) (acc + 1)
termination_by x _ => x
decreasing_by exact Nat.lt_succ_of_le Nat.and_le_right

end EliudsEggs

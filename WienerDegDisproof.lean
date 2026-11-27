namespace WienerDegDisproof

def adj (u v : Fin 5) : Bool :=
  (u == 0 && v == 1) || (u == 1 && v == 0) ||
  (u == 0 && v == 2) || (u == 2 && v == 0) ||
  (u == 0 && v == 3) || (u == 3 && v == 0) ||
  (u == 0 && v == 4) || (u == 4 && v == 0) ||
  (u == 1 && v == 2) || (u == 2 && v == 1) ||
  (u == 1 && v == 3) || (u == 3 && v == 1)

def deg (u : Fin 5) : Nat :=
  (List.finRange 5).countP (fun v => adj u v)

def maxDeg : Nat :=
  ((List.finRange 5).map deg).foldl Nat.max 0

def stepDist (d : Fin 5 → Fin 5 → Option Nat) (u v : Fin 5) : Option Nat :=
  if u == v then some 0
  else
    let base := d u v
    let via := (List.finRange 5).foldl (fun acc w =>
      if adj u w then
        match d w v with
        | some dwv =>
          let cand := 1 + dwv
          match acc with
          | none => some cand
          | some c => some (Nat.min c cand)
        | none => acc
      else acc) none
    match base, via with
    | some a, some b => some (Nat.min a b)
    | some a, none => some a
    | none, some b => some b
    | none, none => none

def dist : Fin 5 → Fin 5 → Nat :=
  let d0 (u v : Fin 5) : Option Nat := if u == v then some 0 else if adj u v then some 1 else none
  let d1 := stepDist d0
  let d2 := stepDist d1
  let d3 := stepDist d2
  let d4 := stepDist d3
  fun u v => (d4 u v).getD 999

def transmission (u : Fin 5) : Nat :=
  ((List.finRange 5).map (fun v => dist u v)).foldl (· + ·) 0

def wiener : Nat :=
  (((List.finRange 5).map transmission).foldl (· + ·) 0) / 2

theorem wiener_deg_claim_refuted : wiener + maxDeg < 5 * (5 - 1) - 1 := by decide

end WienerDegDisproof

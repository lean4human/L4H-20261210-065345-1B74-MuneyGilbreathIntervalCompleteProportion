import Mathlib

def MuneyGilbreath.difference (s : List ℤ) : List ℤ :=
  List.zipWith (fun x y => |y - x|) s s.tail

def MuneyGilbreath.row (s : List ℤ) : ℕ → List ℤ
  | 0 => s
  | r + 1 => MuneyGilbreath.difference (MuneyGilbreath.row s r)

def MuneyGilbreath.isGilbreath (s : List ℤ) : Prop :=
  ∀ r : ℕ, 0 < r → r < s.length → (MuneyGilbreath.row s r).head? = some 1

def MuneyGilbreath.admissible (n : ℕ) (s : List ℤ) : Prop :=
  s.length = n ∧ s.Pairwise (fun x y => x < y) ∧
    (∃ tail : List ℤ, s = 2 :: 3 :: tail) ∧ MuneyGilbreath.isGilbreath s

def MuneyGilbreath.validExtensions (s : List ℤ) : Set ℤ :=
  {k | MuneyGilbreath.isGilbreath (s ++ [k])}

/-- Sum the rightmost entries in rows 1 through the bottom row. -/
def MuneyGilbreath.antiDiagonalSum (s : List ℤ) : ℤ :=
  ((List.range (s.length - 1)).map fun i =>
    (MuneyGilbreath.row s (i + 1)).getLast?.getD 0).sum

def MuneyGilbreath.candidateExtensions (s : List ℤ) : Set ℤ :=
  let last := s.getLast?.getD 0
  {k | |k - last| ≤ MuneyGilbreath.antiDiagonalSum s + 1 ∧ (k - last) % 2 = 0}

/-- For an admissible sequence, this equality is equivalent to zero defect
    by Muney's Definition 8. -/
def MuneyGilbreath.intervalComplete (s : List ℤ) : Prop :=
  MuneyGilbreath.validExtensions s = MuneyGilbreath.candidateExtensions s

/-- The uniform proportion in the finite nonempty family at length n ≥ 2. -/
noncomputable def MuneyGilbreath.intervalCompleteProportion (n : ℕ) : ℝ :=
  let family : Set (List ℤ) := {s | MuneyGilbreath.admissible n s}
  let complete : Set (List ℤ) := {s | s ∈ family ∧ MuneyGilbreath.intervalComplete s}
  (complete.ncard : ℝ) / (family.ncard : ℝ)

/-- The first question of Muney's §16(2), with m + 2 ranging over all source lengths. -/
def wishpool_target_prop : Prop :=
  ∃ p : ℝ, Filter.Tendsto (fun m : ℕ => MuneyGilbreath.intervalCompleteProportion (m + 2))
    Filter.atTop (nhds p)

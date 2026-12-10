import Mathlib

/-- Count binary row pairs with increasing original rows and decreasing Gram rows modulo two.
Natural codes compare rows lexicographically with the first coordinate as the most significant bit. -/
def a181278BinaryGramCount (n : Nat) : Nat :=
  ((List.range (2 ^ n)).product (List.range (2 ^ n))).countP fun (p : Nat × Nat) =>
    let parity (r : Nat) := ((List.range n).filter (fun i => r.testBit i)).length % 2
    let dot := ((List.range n).filter (fun i => p.1.testBit i && p.2.testBit i)).length % 2
    decide (And (p.1 < p.2) (2 * parity p.1 + dot > 2 * dot + parity p.2))

/-- Barker’s recurrence from the fourth term, with the last summand moved to the left. -/
def wishpool_target_prop : Prop :=
  forall n : Nat, 4 <= n ->
    a181278BinaryGramCount n + 16 * a181278BinaryGramCount (n - 3) =
      4 * a181278BinaryGramCount (n - 1) + 4 * a181278BinaryGramCount (n - 2)

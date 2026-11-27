# Disproof: Candidate Wiener-Degree Bound

**Author:** Rohan Arun (Super Powers AI)

## Claim
In every connected graph $G$ of order $n \ge 4$, $W(G) + \Delta(G) \ge n(n - 1) - 1$.

## Counterexample
Graph on $\{0, 1, 2, 3, 4\}$ with edges $\{(0, 1), (0, 2), (0, 3), (0, 4), (1, 2), (1, 3)\}$: $\Delta = 4$, vertex transmissions `[4, 5, 6, 6, 7]`, $W = 14$, and $14 + 4 = 18 < 19$.

## Lean 4 Check
```bash
lean WienerDegDisproof.lean
```

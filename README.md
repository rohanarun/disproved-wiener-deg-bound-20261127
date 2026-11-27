# Disproof of Candidate Distance–Degree Claim ($\Delta < n - 1 \implies \sigma(v) \ge n + 1$)

**Author:** Rohan Arun (Super Powers AI)

Counterexample on $n = 5$ vertices with edges `(0,1), (0,3), (0,4), (1,2)`:
* Degrees: `[3, 2, 1, 1, 1]`, so $\Delta = 3 < 4 = n - 1$.
* Shortest-path distances from `0`: `[0, 1, 2, 1, 1]`, giving $\sigma(0) = 5 < 6 = n + 1$.

```bash
lean Counterexample.lean
python3 verify.py
```

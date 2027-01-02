---
name: Amplifying a rotation discrepancy into constant digit blocks
does: Forces irrationality of positive combinations of finitely many binary series despite possible carries.
use_when: Several digit rows use a common minimizing colour with bounded row corrections.
kind: rigidity
field: Irrational rotations
status: proved
checked: Codex checked amplification, all three pairwise gaps and the finite-tail obstruction.
source: https://github.com/jrusakie/erdos-168/blob/85662f47c387be0606e493379952fd5772392279/strips.pdf pp. 1–3, Lemma 1 and Theorem 1
found: 2026-12-26
---

## Statement

**PROVED** in the paper for the triple-cover increment array. **CHECKED** Here is the sufficient abstract form. Let \(\theta\) be irrational, \(S_r(a)\) count \(1\le i\le a\) with \(-\lfloor3i\theta\rfloor\equiv r\pmod3\) and \(T_r(a)\) those with \(1-i\equiv r\). Let \(U_r-U_{r-1}=S_r-T_r\), cyclically. For finitely many rows let \(f_b(a)\) indicate that colour zero minimizes \(U_r(a)+E_{r,b}(a)\), ties allowed, where all errors are bounded. Take nonnegative rational \(w_b\). If a row of positive weight takes both digits infinitely often, then \(\sum_{a\ge0}2^{-a}\sum_b w_b f_b(a)\) is irrational.

## Why it works

**CHECKED** Choose convergent denominators \(q\) not divisible by three. Comparing with a rotated grid, all displacements have the same sign and magnitude below \(1/q\). Each endpoint of a third can be crossed by at most one grid point. Thus the three integers \(3S_r(q)-q\) stay bounded and none vanishes. Pass to a fixed vector. For each fixed prefix of length \(a\), sufficiently large such \(q\) reproduce its labels immediately after \(q\) by irrationality and \(q\theta\to0\bmod1\). Append to amplify the vector to any positive multiple. Since \(3T_r(a)-a\) stays bounded, every pairwise gap becomes arbitrarily large. The gaps change by at most one per step, so there are arbitrarily long intervals of one common winning colour.

Clear weight denominators and call the total \(M\). Rationality makes the rescaled binary tails \(\sum_{j\ge1}2^{-j}\sum_b w_b f_b(n+j)\) a finite subset of \([0,M]\). An extremal block of length \(L\) puts a tail within \(M2^{-L}\) of 0 or \(M\), forcing eventual equality. That contradicts recurrence of both digits.

## Limits

**PROVED** The source uses \(\theta=(1+1/\log_2 3)/3\), the colour formula in [first-reversal](first-reversal.md) and rows \(4\le b\le B\) where deletion leaves the correction unchanged. It verifies recurrence for row 4 using indices 96 and 4228 shifted by \(q\). I did not reprove the cited cover formula. Infinite strips lose bounded corrections and the common denominator. Negative weights can mask a digit.

## Tried on

- Erdős 168(ii) (2026-12-26) — PROVED on every finite such strip with positive weight at 4. The full density remains outside the test.
- Yang–Mills (2026-12-26) — ARGUED no use. No finite tail alphabet or irrational ordering of the cutoff observables is given.

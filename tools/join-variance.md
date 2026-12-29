---
name: Variance lower bound from a directed move imbalance
does: Force fluctuations of a count even after adding an arbitrary observable conserved by the moves.
use_when: A legal local join raises the count by one and its normalized incoming minus outgoing rate changes little.
kind: bound
field: Statistical mechanics and graph covers
status: proved
checked: Codex checked the change of variables, normalization and thinning correction by hand.
source: https://hexagonmath.org/2612.07532v1 §7.1–7.4, in particular (7.2), pp. 19–21
found: 2026-12-27
---

## Statement

**PROVED** for marked covers. **CHECKED** On a finite space with law π>0 take nonnegative directed rates J(x,y) with count A(y)−A(x)=1 and R(y)=R(x) on their support. Put D(x)=Σ_y J(x,y), Δ(x)=Σ_y π(y)J(y,x)/π(x)−D(x). Suppose |Δ(y)−Δ(x)| ≤ C/M on allowed moves with C,M>0. For any u,w real,
\[
 \operatorname{Var}(uA+wR)\ge (M/C)u^2 E D.
\]
If conditional on (B,R) the count A is Binomial(B,p), 0<p≤1, then Var(uB+wR) ≥ Mu² E D/(Cp²)−u²(1−p)E B/p.

## Why it works

**CHECKED** Reverse the sum to get E Δf = E Σ_y J(X,y)(f(y)−f(X)). Use f=1, Δ, uA+wR. This gives zero mean, EΔ² ≤ C E D/M and covariance u E D. Cauchy–Schwarz proves the result, including the trivial E D=0 case. Condition on B,R for the second inequality with u replaced by u/p.

**PROVED** The cover application splits a marked strip and exchanges one or two upper lists with matching types. For j exchanges the inverse joins have rates M^{−j}. A split has one extra choice but the lost mark costs a factor exp(−y)/M at activity M exp y. Bounded lengths leave only O(1/M) change in the normalized imbalance.

## Limits

**ARGUED** A lower bound needs frequent moves, supplied separately by Lemma 7.2 in the paper. I did not check its compactness argument. The bound weakens or vanishes for rare joins, poor rate normalization or substantial thinning noise.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, worth testing as a falsifier of proposed small seam susceptibilities. A move changing a seam count while conserving the chosen bulk statistic gives a lower bound even after bulk subtraction. Check first for positive weights and E D bounded below as the cutoff grows. It does not upper-bound the pressure defect. Open.

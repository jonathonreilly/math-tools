---
name: Rank–trace bound with a positive inertia budget
does: Lower-bound a positive signal's rank from a second moment of the contaminated form and the nuisance positive index.
use_when: Conjugate pairs have no sign but each pair contributes at most one positive direction.
kind: bound
field: Analytic number theory
status: proved
checked: Codex found a direct projection proof without eigenvalue matching and checked equality.
source: https://arxiv.org/pdf/2608.13637 Lemmas 3.1–3.2 and Proposition 4.1, pp. 5–7
found: 2026-12-22
---

## Statement

**PROVED** Let $P,Q$ be Hermitian matrices of equal finite size, $P\ge0$ and $n_+(Q)\le b$ counting strictly positive eigenvalues with multiplicities. Then
$$\operatorname{rank}P\ge 2\operatorname{tr}P+4\operatorname{tr}Q-4b-\|P+Q\|_{HS}^2.$$
Substitute $tP,tQ$ for any $t>0$ to optimize scale. A sum of $b$ differences of two rank-one positive forms satisfies the index condition, regardless of overlaps.

## Why it works

**CHECKED** Write $Q=Q_+-Q_-$ and let $E$ project onto the range of $P$. Expanding $\|P-Q_--E\|^2\ge0$ gives $\|P-Q_-\|^2\ge2\operatorname{tr}P-2\operatorname{tr}(EQ_-)-\operatorname{rank}P$. The trace subtracted is at most $\operatorname{tr} Q_-$. Adding $Q_+$ costs a nonnegative cross term since $Q_+Q_-=0$, and its square contributes at least $4\operatorname{tr}Q_+-4b$ by completing the square at 2 on its range. This even saves $2\operatorname{tr}Q_-$ over the displayed bound. Disjoint projections $P$ and $Q/2$ of ranks $r,b$ attain equality.

**PROVED** In the source a complex vector $a+ib$ and its conjugate enter with transpose, giving $2(aa^t-bb^t)$. Positive inertia cannot increase on pullback. This makes a smoothed prime-side Hilbert–Schmidt estimate usable without assuming all zeros lie on the line.

## Limits

An error of small operator norm can have large trace and large positive index. The source controls a smoothed tail separately. I did not check the analytic estimates or Lean export.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Apply as a falsifier to a proposed low-rank explanation of a rectangular trace after twists. Count positive nuisance directions before any trace estimate. If they grow with cutoff, this gives no useful exclusion. Lower rank bounds do not prove vacuum dominance.
- Simplicity of zeta zeros (2026-12-22) — PROVED partial bound in the source. A second moment too far above its minimal value prevents full simplicity by this method.

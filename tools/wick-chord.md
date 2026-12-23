---
name: Local Wick bounds from stability at two masses
does: Turns two extensive vacuum estimates and a mass-shift identity into a volume-independent local exponential bound.
use_when: A positive source shifts a quadratic bare coefficient and uniform estimates are known only for constant sources.
kind: bound
field: Scalar field theory
status: proved
checked: Codex checked the pressure chord, finite-volume quantifiers and necessity of the scheme correction. Torus stability is cited and the counterterm integral was not recomputed.
source: https://hexagonmath.org/pdf/2611.00369v2 §§12–13, Proposition 12.8 pp. 139–141 and Proposition 13.2 p. 143, Lemma 29.2.
found: 2026-12-22
---

## Statement

**PROVED · abstract transfer.** At each mesh $k$ let $N_X(q)$ be the moment generating functional of a real subtracted density on a finite set $X$, with site volume $v_k$. Suppose for each nonnegative source extended by zero to arbitrarily large tori $T$,
\[
 \log N_X(q)\le\log N_T(q)\le\sum_{x\in X} v_k p_T(q_x),
 \quad p_T(u)=|T|^{-1}\log N_T(u{\bf1}),
\]
where $|T|$ is physical volume. The second inequality is the reflected chessboard bound. Suppose a positive mass shift $s_T$ satisfies
\[
 |T|p_T(s_T)=\log Z_T(M_1)-\log Z_T(m)+B_T .
\]
For all sufficiently fine meshes assume $\liminf_{T\to\infty}s_T\ge s_*>0$ and $\limsup_{T\to\infty}p_T(s_T)\le C$ with $C\ge0$ independent of mesh. Then for $0\le q_x\le s_1<s_*$,
\[
 \log N_X(q)\le(C/s_*)\sum_x v_k q_x .
\]

## Why it works

**CHECKED** The convex chord from zero gives $p_T(u)\le u[p_T(s_T)]_+/s_T$ throughout the interval for all sufficiently large tori. Take volume to infinity with $X,k$ fixed. Uniformity in $k$ is needed only for the resulting constants.

**PROVED** In CP $s_T$ is half the difference of bare mass-squared coefficients at two physical masses. The source-free upper estimate at $M_1$ and lower estimate at $m$ are **CITED** from Bałaban. The difference of vacuum counterterms must be combined with the Wick subtraction times the mass shift in $B_T$. CP uses a derivative identity for the vacuum energy in §29. The torus conventions at a given mesh approach the free convention in the volume limit.

## Limits

**CHECKED** Requires both the sign of the shift and a finite bound on $B_T/|T|$ after subtraction. A negative source needs a different argument. Exponential stability with a constant per fine site loses powers of the spacing.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested for composite observables.** A local action tilt changes the plaquette coupling. Check for a positive shift of fixed physical size with bounded subtracted pressure per physical volume and a valid reflection tiling. A divergent contact variance is an immediate warning. This estimate tolerates a volume error and cannot certify the absolute gap test.
- **ARGUED · Wick square in scalar QED₃ (2026-12-22), open beyond the sign region.** Test for a lower bare mass coefficient at another reference mass first.

---
name: Positive-part Jensen at commuting endpoints
does: Bound a cross trace at a root by its terminal mean using commutation only at those endpoints.
use_when: A law respects separately convex tests but the desired matrix function need not be operator convex.
kind: comparison
field: Matrix convexity
status: proved
checked: CHECKED by Codex by differentiating the penalty and bounding its mixed term.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/locc-turns/locc-turns.pdf §2.2, Lemma 2.2, pp. 4–5
found: 2026-12-28
---

## Statement

PROVED. On a compact convex product in finite dimensions let $\mu$ be a probability satisfying $f(x_0,y_0)\le\int f\,d\mu$ for all continuous separately convex real $f$. Let $M(x),N(y)$ be affine Hermitian matrices of the same finite size, commuting at the root and at every support point. Then
\[
 \operatorname{tr}(M_+N_+)(x_0,y_0)\le\int\operatorname{tr}(M_+N_+)\,d\mu .
\]
Positive parts use spectral calculus. Terminal laws of finite martingales updating one block per step qualify, as do weak limits with converging roots.

## Why it works

Use $g_a(t)=(t+\sqrt{t^2+a^2})/2$ for $a>0$ and $F=\operatorname{tr}(g_a(M)g_a(N))$. Write $S=[M,N]$ and add a large multiple of $R=(b+\|M\|^2+\|N\|^2)\|S\|^2$ using Frobenius norms. CHECKED in an $M$ direction $V$ put $D=[V,N]$. The mixed term in $R''$ is bounded below by $-\|V\|^2\|S\|^2-16\|M\|^2\|D\|^2$. Thus $2b\ge1+16\max(\|M\|^2,\|N\|^2)$ throughout bounding balls gives $R''\ge\|V\|^2\|S\|^2+\|D\|^2$, also symmetrically.
 
Where this curvature vanishes for unit $V$, both $M,V$ preserve each eigenspace of $N$. There $F$ reduces to a positively weighted sum of convex spectral traces. Add $\eta(\|M\|^2+\|N\|^2)$, $\eta>0$, for strict curvature there. Compactness of the remaining directions away from a neighborhood gives a finite penalty multiplier. Apply Jensen, cancel $R$ at both ends and take $\eta\downarrow0$ then $a\downarrow0$.

## Limits

No uniform multiplier for approximately commuting endpoints follows. Trace convexity in the eigenspaces suffices. I did not verify the subsequent dimension descent in full.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED possible check on conditional boundary observables. Test whether the two terminal matrices commute for two loops based at the same site. Generic SU(2) holonomies fail, and a common simultaneous conjugation does not help. No direct pressure estimate.
- Morrey’s planar rank-one convexity question (2026-12-28) — ARGUED a possible separation test on embedded product subspaces. Extension to every rank-one direction remains essential.

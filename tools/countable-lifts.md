---
name: Countable ambiguity of lifts on almost disjoint ranges
does: Rule out arbitrary binary diagonal actions by restricting operator lifts to the compact part of a left ideal.
use_when: The source is nonseparable but has countably many separating functionals and many ranges disjoint modulo finite rank.
kind: counterexample
field: Banach operator algebras
status: proved
checked: Codex checked finite deletion, the uniform exceptional set and cardinal arithmetic
source: https://hexagonmath.org/2612.05876v1 §4.3, counting lifts for closed one-sided ideals
found: 2026-12-22
---

## Statement

PROVED. Let $E\ne0$ be a norm-closed left ideal in $B(H)$ for a separable infinite-dimensional Hilbert space. Put $E_0=E\cap K(H)$. Choose continuum many isometries $U_\alpha$ onto coordinate subspaces with pairwise finite overlaps (encode finite prefixes of binary sequences). Let $\Lambda_U X=UX$. If $T,T'\in B(E)$ agree on $E_0$, then $T\Lambda_{U_\alpha}=T'\Lambda_{U_\alpha}$ outside one countable set.

Consequently no algebra homomorphism $\Phi:B(E)\to B(Y)$ admits lifts $T_a$ for all binary functions on these indices satisfying $\Phi(T_a)\Phi(\Lambda_{U_\alpha})y=a_\alpha\Phi(\Lambda_{U_\alpha})y$ with each $\Phi(\Lambda_{U_\alpha})y\ne0$ for a common $y$.

## Why it works

CHECKED. For $g\in E^*$ killing $E_0$, remove pairwise overlaps within each finite list. These finite-rank changes disappear under $g$ after right multiplication by any $X_\alpha\in E$. Orthogonal ranges give $\|\sum a_\alpha U'_\alpha X_\alpha\|\le\|a\|_2$ for contractions $X_\alpha$. Taking independent norming trials gives $\sum\|g\Lambda_{U_\alpha}\|^2\le\|g\|^2$. Apply this to each matrix coefficient of $T-T'$ and take a countable union. Since $E_0$ is separable and $|E|=\mathfrak c$, there are at most $\mathfrak c$ restrictions. Each allows at most $\mathfrak c^{\aleph_0}=\mathfrak c$ countable modifications, short of $2^\mathfrak c$.

## Limits

The diagonal actions have to exist. The paper constructs them from a Calkin representation. I did not check the other Bochner-space endpoint factorizations.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No use apparent. The obstruction needs uncountably many independent diagonal choices and gives no quantitative finite-volume rate.

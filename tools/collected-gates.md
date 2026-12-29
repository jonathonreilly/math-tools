---
name: Collecting reverse mass at reused interpolation gates
does: Bounds accumulated local defects by a power of the number of distinct joins even when intermediate values are reused freely.
use_when: The computation is a directed acyclic graph and expanding its output to a tree repeats the same local estimate many times.
kind: bound
field: Metric geometry and circuit complexity
status: proved
checked: Codex checked the ordered-pair potential and extended the Hölder exponents to powers between one half and two.
source: https://github.com/fabricefoy/math/blob/d65daca5e8b490c75e4e24b9f5977c1b62060774/preprints/depth-stability/depth-stability.pdf §18.1, Corollary 6, pp. 18–19
found: 2026-12-28
---

## Statement

**PROVED** for $q=1$. **CHECKED** for $1/2\le q\le2$. In a CAT(0) ball of radius $B>0$ compute an output $w$ from inputs by $N\ge1$ binary joins $z_i=[x_i,y_i]_{t_i}$, $0<t_i<1$, in a finite acyclic program. Copies and reuse are free. Put $\tau_i=t_i(1-t_i),\ \ell_i=d(x_i,y_i)$. Suppose a real function $f$ is nonpositive on inputs and at each join
$$
f(z_i)\le (1-t_i)f(x_i)+t_i f(y_i)+A\tau_i\ell_i^q,\qquad A\ge0 .
$$
Then $f(w)\le A B^q(N/4)^{(2-q)/3}$. In particular when $q=1$ and $A>0$, a target with $f(w)\ge h>0$ needs $N\ge4(h/(AB))^3$.

## Why it works

**CHECKED.** Start at $w$ with mass one. In reverse topological order collect all uses of gate $i$ into mass $\mu_i$ before passing it to its two parents in fractions $1-t_i,t_i$. The current labels $u_j$ with masses $p_j$ have ordered-pair potential $\sum_{j,k}p_jp_k d(u_j,u_k)$. Splitting cannot decrease the cross terms with other labels, by convexity of distance. The former self-pair contributes a new $2\mu_i^2\tau_i\ell_i$. The potential goes from zero to at most $2B$. The analogous squared-distance potential to the ball center also telescopes, by CAT(0). Thus
$$
\sum_i\mu_i^2\tau_i\ell_i\le B,\qquad
\sum_i\mu_i\tau_i\ell_i^2\le B^2,\qquad \sum_i\tau_i\le N/4 .
$$
Use Hölder on these sums with powers $(2-q)/3,(2q-1)/3,(2-q)/3$, omitting zeros. Their product of summands with these powers equals $\mu_i\tau_i\ell_i^q$. Telescope the local $f$ inequalities.

## Limits

Collect before squaring. Splitting separately for each use loses precisely the mixed products that make the gate count possible. The first and third powers turn negative above two and the second below one half. The application needs a function with a positive target height and a verified local defect. I have not certified the oscillating metric, its separation constant or the source's Lean files.

## Tried on

- Approximation by reusable geodesic joins (2026-12-28) · **PROVED** cubic lower bound in the source for its constructed witness. **ARGUED** to obtain a stronger bound from a new potential, first check scale dependence of $A$ and the target height together.
- Yang–Mills (2026-12-28) · **ARGUED** no direct use. A renormalization recursion with additive errors independent of $t(1-t)$ or chord length already fails the local premise.

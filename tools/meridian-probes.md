---
name: Separating trace classes by parallel meridians
does: Detect independence of closed diagrams by probing one minimal idempotent per simple block.
use_when: Closure forgets multiplication within each block but linking with an extra strand acts by a scalar.
kind: algebraic
field: Annular skein theory
status: proved
checked: CHECKED by Codex. Derived the recovery coefficients and a two-block instability example by hand.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/homflypt-annulus-symmetric-functions.html — §5, HC 2.61 and 1.55, with §§6–7 for specializations
found: 2026-12-28
---

## Statement

PROVED in §5 using CITED trace evaluations. Here is the finite linear algebra needed to apply the argument. Work over a field $K$ (extend an integral domain to its fraction field for an independence test). For each degree take a split semisimple algebra, a cyclic linear closure $C$ into a common vector space, and one diagonal matrix unit per simple summand. Call their closures $u_i$. Suppose attaching $j$ parallel probes and then evaluating gives a well-defined linear functional $g_j$ on that space with
$$g_j(u_i)=c_i z_i^j,\qquad c_i\ne0.$$
For any finite selection of $m$ blocks, including across degrees, require the $z_i$ distinct and the same functionals for $0\le j<m$. Then these $u_i$ form a basis of the selected blocks' closure image. Any spanning list of length $m$ there is a basis. Thus in the positive annular skein, generation by cycle products and one block per partition give independence of the cycle monomials, provided the probe conditions hold across the degrees under consideration.

## Why it works

CHECKED. Cyclicity kills off-diagonal units and equates all diagonal closures in each block by swapping $E_{ab}E_{ba}$. For $x=\sum a_i u_i$, replace $t^j$ by $g_j(x)$ linearly in
$$c_i^{-1}\prod_{k\ne i}(t-z_k)/(z_i-z_k).$$
The result is $a_i$. The trick is finding probes that descend to **the target quotient**. A character defined only before taking closure would be circular.

## Limits

CITED. The generic annular evaluation uses independent parameters. I did not derive the linking eigenvalues or the Hecke spanning theorem. Distinctness can disappear under specialization. Over $\mathbb C$ errors bounded by $\epsilon$ in each probe cost at most $\epsilon |c_i|^{-1}\prod_{k\ne i}(1+|z_k|)/|z_i-z_k|$. With unit weights and nodes $1,1-h$, the difference of the classes reads $(0,h)$ in the first two probes.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED, failed for a centre probe alone. In a cut SU(2) character expansion, meridians acting by the central sign see only parity. Spin 0 and spin 1 both return $+1$ at every power. A richer probe must resolve multiplicities and control inversion as the cutoff grows.

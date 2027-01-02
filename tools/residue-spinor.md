---
name: Determining a spinor line before chirality projection
does: Reduce an entire family of fermionic amplitudes to one scalar using matched residue data.
use_when: The desired projected coefficient can vanish on the reduction while a larger Clifford module has a transverse test state.
kind: rigidity
field: Supergeometry and conformal field theory
status: proved
checked: Codex checked the contraction equations and parity phase in a split local frame
source: https://arxiv.org/pdf/2612.35607v1 §3, Proposition 8 and equation (6), PDF pp. 17–18. Calibration hypotheses in Theorem 1
found: 2026-12-26
---

## Statement

PROVED. Over a local finite exterior algebra over $\mathbb C$, take the full spin module (or its dual with dual action) of a split nondegenerate quadratic module $E\otimes T$, $T$ an even nondegenerate target. Let $K\subset E$ be a maximal isotropic direct summand of half rank admitting a hyperbolic completion. For an even line-valued functional $B$, define $b(u,v)\in E$ by
$q_E(k,b(u,v))=B(c(k\otimes v)u)$ for all $k$, using the ordered Clifford action including preceding-slot signs. If $b(u,v)\in K$ for every external state $u$ and $v\in T$, $B$ lies on the pure spinor line killed by $K\otimes T$. A component with nonzero body fixes its scalar relative to a generator and makes that scalar a unit.

## Why it works

CHECKED. Isotropy forces each annihilator equation. Complete to a hyperbolic basis and pass to the exterior model with these annihilators acting by contraction. For any nonempty monomial choose one of its coordinates. The coefficient after contraction reads its coefficient up to sign, even with nilpotents, so just the vacuum line remains. In the source $K$ is the image of pairs of regular differentials with matching ordinary periods under their raw Ramond residues. Passing from complementary exterior duality to puncture conventions changes the right-degree $j$ factor by $(-1)^{j(j-1)/2}/i^j$, equal to one for even $j$ and $-i$ for odd $j$, up to common normalization.

## Limits

The proportionality factor can vary in moduli. One needs the full module before projection and compatible phases. The matched residue input, contact terms and all-order free-field comparison were not independently proved. A nilpotent projected component is not a pivot.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. The pure gauge transfer space does not come with a half-dimensional Clifford annihilator.
- Higher-genus superstring measures (2026-12-26) · ARGUED. Test whether the rank of the period-matched residue image jumps on the proposed extension locus before comparing a scalar.

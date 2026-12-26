---
name: A Frobenius cubic from ordinary isogeny counts
does: Turn collisions of three types of generic isogeny kernels into an integral annihilating polynomial on Albanese varieties.
use_when: A height-three split block specializes to connected height one and étale height two with dense ordinary points.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex on graph counts, raw coefficients, cancellation without commuting the two residual operations, and integral descent.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-rational-Hodge-conjecture-for-CM-abelian-varieties-October-6-2026/paper.pdf §§5.2–5.4, especially §5.4
found: 2026-12-26
---

## Statement

PROVED in the paper's split unitary moduli setting. Here is the sufficient form of the counting step. Let $q$ be prime, with smooth proper marked moduli components over $\mathbb Z_q$ and good Albanese factors, each defined over the residue field after reduction. Assume the following.

* Ordinary geometric points are dense in each special component, and finite sums of same-component Albanese differences generate its reduced Albanese geometrically.
* The selected active $q$-divisible block has height three, Lie rank one, and at an ordinary point splits into multiplicative height one and étale height two. Other selected blocks are purely multiplicative or étale. Opposite blocks are polarization duals with prime-to-$q$ polarization degree.
* Integral raw neighbor endomorphisms $D_i$, $i=1,2,3$, on the Albanese product act on same-component differences by sums of all generic $i$-planes of active $q$-torsion, each once. The multiplier is $q^i$, the other selected kernels are connected $q^i$-torsion, and the opposite kernels are annihilators at that multiplier. Quotients specialize by flat kernel closure. The target including its prime-to-$q$ marking is determined by kernel and multiplier, compatibly with composition and Frobenius. The all-connected multiplier-$q$ quotient acts on full tuples by $q$-power Frobenius.

Then on the reduced Albanese product, with $\Phi$ the $q$-power endomorphism,
\[
 \Phi^3-D_1\Phi^2+qD_2\Phi-q^3D_3=0 .
\]
The paper verifies the inputs for its level and sufficiently good completely split primes. Its $D_i=C_0^i T_i$ include central clearing. The $T_i$ alone have a different normalization.

## Why it works

PROVED. In the generic three-space mark the line specializing to connected torsion. A $b$-plane of the two-dimensional label quotient has $q^b$ graph lifts disjoint from this line. All specialize to the same étale subgroup since each label component of the closure has rank one. There is one full preimage containing the line. Label components lift by idempotents, so no split lift over the valuation ring is required.

Let $X$ be the connected quotient, $Y$ the sum over étale lines at multiplier $q$, $Z$ the full étale plane at multiplier $q^2$. The neighbor sums on ordinary tuples are
\[
 N_1=X+qY,\qquad N_2=XY+q^2 Z,\qquad N_3=XZ .
\]
CHECKED. Degrees are $1+q(q+1)$, $(q+1)+q^2$, $1$. Frobenius permutes line choices. With $XY=YX$ and $XZ=ZX$, the $Y$ and $Z$ terms separately cancel in $X^3-N_1 X^2+qN_2X-q^3N_3$. No $YZ=ZY$ is used. Evaluate on differences of ordinary points, extend by density and use finite-sum generation. This works integrally. Tensoring the geometric point group over a finite field with $\mathbb Q$ would erase torsion and make the check vacuous.

## Limits

Raw multiplicities and the entire level structure matter. The formula is for Frobenius pullback on $H^1$ as well, where additivity holds. I did not audit representability, extension of Hecke operators or the model's good-prime exclusions.

## Tried on

- Langlands–Kottwitz congruence relations (2026-12-26). ARGUED for other unramified blocks. Check whether two graph lifts with equal special label actually specialize to the same marked target. A failure invalidates these coefficients.
- Yang–Mills (2026-12-26). ARGUED no use identified. Finite fibers merging with exact multiplicities and commuting Frobenius have no identified transfer analogue.

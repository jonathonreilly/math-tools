---
name: Recovering a fiber comparison with two square substitutions
does: Turn a specified degree-two variation isomorphism into cycle actions via third cohomology of uniruled models.
use_when: One quadratic base change gives algebraic degree-three maps and a second makes a reducible conic with fixed boundary types.
kind: construction
field: Algebraic geometry and Hodge theory
status: proved
checked: CHECKED by Codex on the Leray degree, fixed-boundary exclusion, signs, codimension and normalization.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Algebraic-Kuga-Satake-correspondences-and-Hodge-conjectures-on-a-K3-quadratic-locus-September-30-2026/paper.pdf §6, especially §§6.3–6.5, applied in §6.6
found: 2026-12-26
---

## Statement

PROVED. Over a nonempty Zariski open $O\subset\mathbb A^1_\mathbb C$ let $S,X$ be smooth projective families of connected surfaces, $S_t$ K3. Suppose

1. $U\subset R^2 f_*\mathbb Q$ for $f:S\to O$ is a polarized rational variation of K3 type with nondegenerate cup form, nonconstant period and simple fibers except at countably many points.
2. Commuting relative involutions $j,\delta$ on $g:X\to O$ give $e=(1+j)(1-\delta)/4$ killing $R^q g_*$ for $q\ne2$. A specified isomorphism of rational Hodge variations $\phi:U\to eR^2g_*\mathbb Q$ is given.
3. For $s$ in a nonempty Zariski open, both total spaces after $t=s+u^2$ admit smooth projective uniruled threefold models.

On a nonempty Zariski open $G\subset O$ outside a countable subset, $\phi_b$ on $U_b$ is the action of a rational codimension-two cycle on $S_b\times X_b$. No isometry assumption.

## Why it works

PROVED. First lift the flat tensor $\phi$ composed with orthogonal projection by CITED global invariant cycles and semisimplicity to a Hodge class on a resolved relative product. Its **action on $H^3$** is algebraic. Indeed resolving a dominating surface times $\mathbb P^1$ splits a uniruled threefold's $H^3$ through twisted curve $H^1$ by blowup and ample curve splittings. Divisors implement the resulting Hodge maps. On an affine $u$-curve this supplies the comparison on $H^1(R^2)$ after projection. Spread a successful cycle over an open $s$-line by a dominating Hilbert stratum and normalized trace of a finite multisection. Fix the models, that open $G$ and this correspondence **before** varying $b$.

Now set $s=b+v^2$. In $u^2+v^2=(t-b)w^2$ take the difference $D$ of cylinders over the complete lines $u=\pm iv$ at $t=b$. Each term restricts to zero on the projective threefold fibers over good $v$ for input in $U_b$. Dual test classes restrict to invariants, absent by simplicity, nonconstant period and the fixed-part theorem. The first square pullback preserves the monodromy image since a loop around smooth $s$ switches sheets with trivial action. Hence the cylinder lies in $H^1(R^3)$ over the affine $v$-curve, exactly where the first comparison applies. Naturality of the Thom map identifies its two coefficient classes.

CHECKED. The omitted divisors consist of two fixed infinity families and two copies for each excluded $s=c$ of the fixed open model $t=c+u^2$. The weight-four error factors through their fixed lowest $H^2(-1)$ by localization, strictness and splitting. A nonzero map from simple $U_b$ into this fixed space after removing twists would be injective. Each rational injection fixes the source filtration by pullback, met only discretely per chart. Countably many injections suffice. The lines meet once and their sum has degree zero on either, so the difference squares to $-4$. With $\widehat C$ the closure of the pulled-back comparison, use
\[
 -\tfrac14 e_b\,{}^tD_X\,\widehat C\,D_S .
\]
Its codimension is $3+4+3-4-4=2$. Using the sum of lines would give zero.

## Limits

One cannot vary the discarded types with $b$ or compare only on the wrong Leray quotient. The source constructs uniruled models for its pencils in §5 using a Hodge line of degree one after base change. I did not verify the stack descent, resolutions or the cited mixed Hodge theory.

## Tried on

- Kuga–Satake conjecture (2026-12-26). PROVED use on the paper's quadratic locus with the curve source. ARGUED for another pencil, test uniruledness of both first pullbacks before constructing any cylinders.
- Yang–Mills (2026-12-26). ARGUED no direct use. An error in a fixed Hodge type is eliminated by exact vanishing of Hom spaces. Scale-dependent low energies need quantitative bounds even with a fixed symmetry type.

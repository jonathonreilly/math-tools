---
name: Refining a periodic family of aisles by independent perturbations
does: Turns a rotation by two fifths and a family of nested aisles into a slicing with a uniform support bound.
use_when: A complex central charge may have dense image and fails to control two numerical coordinates.
kind: construction
field: Bridgeland stability
status: proved
checked: Codex checked the four half-planes, shift indices, support estimate and discrete termination mechanism.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-Gepner-stability-condition-on-every-smooth-quintic-threefold-September-24-2026/paper.pdf §§2–4, especially §4 on the finer grid and support, Appendix A
found: 2026-12-26
---

## Statement

**PROVED.** Here is the §4 criterion with its numerical inputs isolated. Work in a triangulated category with a numerical class in a full rank-four lattice $\Lambda$, an exact autoequivalence $\Phi$ inducing $M$ on $\Lambda$, and $\Phi^5\simeq[2]$. Suppose $Z M=e^{2\pi i/5}Z$ for a charge homomorphism to the complex numbers (extended real-linearly), and $(r,c,\Re Z,\Im Z)$ give real coordinates. For all $\eta$ in one open square about zero take bounded $t$-structure aisles $U_\eta$ (nonpositive parts). Write $A_\eta=U_\eta\cap(U_\eta[1])^\perp$ with right Hom orthogonality. Require

* $\Phi U_\eta\subset U_\theta$ for **all pairs** in the square,
* no nonzero object of $A_\eta$ has zero class, and $\Im Z/b+\eta_0 r+\eta_1 c\ge0$ there for a fixed $b>0$.

Then after shrinking the square once, $V_k^\eta=\Phi^m U_\eta[j]$ for $k=2m+5j$ is well-defined, $V_{k+1}^\alpha\subset V_k^\beta$, $V_{k+5}=V_k[1]$. There is a locally finite numerical Bridgeland stability condition with charge $Z$, phase advanced by $2/5$ under $\Phi$, and $\|v(E)\|\le C|Z(E)|$ for semistables.

For the smooth complex quintic with hyperplane $H$, use $D^b\operatorname{Coh}$, $\operatorname{ch}=r+cH+dH^2+eH^3$, and $\Phi=T_{\mathcal O}\circ(-\otimes\mathcal O(1))$. For $t=\frac12\cot(\pi/5)$, $\lambda=e^{2\pi i/5}$ one has $b=5t$ and
\[
 Z/5=(\lambda-1)r/5+(t^2-5/6+it/2)c+(-1/2+it)d-e .
\]
The initial square has half-width $5\cdot10^{-6}$. See [the comparison](tilt-overlap.md) for the input.

## Why it works

**CHECKED.** Set $D_i^\eta=\Phi^i U_\eta$. If $D_3^\alpha\cap(D_0^\beta[1])^\perp$ contains nonzero objects with endpoints tending to zero, each lies in the two endpoint hearts and every intermediate heart at indices 1 and 2 by nesting. Take a limit $v$ of unit-normalized classes. For $j=0,1,2,3$ the charge satisfies $\Im(e^{-2\pi i j/5} Z(v))\ge0$. For nonzero charge the first three require angle in $[4\pi/5,\pi]$ and the fourth excludes this. At index 1 use the **fixed** middle square. Both signs of both perturbations force $r=c=0$ on $M^{-1}v$, contradicting unit norm. Truncating an object of $D_3^\alpha$ at $D_0^\beta$ puts its degree-zero term in the excluded intersection, since the shifted negative truncation lies in $D_0^\beta[2]=D_5^\beta\subset D_3^\alpha$. Thus $D_3^\alpha\subset D_0^\beta[1]$. The step $3\cdot2-5=1$ now gives the finer nesting.

**PROVED.** The block $V_k^0\cap(V_{k+1}^0)^\perp$ has phases in $[k/5,(k+1)/5]$ by the heart inequalities at $k$ and $k-4$. It belongs to every preceding heart at $k-1$. Transport back from there. A closed perturbation square of half-width $\epsilon$ gives $\epsilon(|r|+|c|)\le |Z|/b$ on the transported class. Invert the coordinates and use only five powers of $M$ up to sign. In particular projection onto the sector bisector costs at least $\cos(\pi/10)\min_{\Lambda\setminus0}\|v\|/C$ per nonzero block factor. This bounds lengths and the classes of subobjects whose quotients remain in the block. Saturate a destabilizer by pulling back the higher-block torsion of its quotient. The added phases are higher, so this preserves destabilization. Choose maximal phase then largest modulus among saturated choices and iterate on the quotient. Concatenate the finite block filtrations, merging equal endpoint phases. The support bound on short sectors gives local finiteness.

## Limits

The refined width and $C$ are ineffective here. Equal-parameter nesting would lose the fixed intermediate test. Discreteness of the **full** lattice is used after support is obtained. I did not independently prove the geometric inputs or formalize the categorical filtration argument.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A finite collection of source derivatives would need to detect every normalized defect in the kernel of the pressure functional. A sequence escaping to higher representations while all those derivatives vanish kills the analogy. No periodic categorical action on Wilson boxes is supplied.
- Other Gepner stability constructions (2026-12-26) — **ARGUED, open.** Test rotated half-planes and whether allowable perturbations span the charge kernel before constructing tilted hearts. A different period needs a new nesting calculation.

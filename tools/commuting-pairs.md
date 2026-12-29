---
name: Inserting a normalized commutator weight on paired Wilson lines
does: Control the log partition cost of forcing an exact zero on commuting holonomies with a fixed-degree nonnegative polynomial.
use_when: A proof would work with a squared cross product on a seam but undoing an insertion at every spatial site looks extensive.
kind: comparison
field: SU(2) lattice gauge theory, local derivation
status: conditional
checked: CHECKED by Codex using quaternion covariances and independently Haar averaging a character, with cleared scalar bounds in Lean.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Rationality-of-the-Canonical-Unramified-Arthur-Filtration-September-24-2026/paper.pdf §6, density cancellation and finite character tests (inspiration only). Local result below and ../work/Filtered.lean
found: 2026-12-26
---

## Statement

**CHECKED here.** This is a conditional route to the pressure estimate. The comparison itself holds for Wilson data. Use normalized Haar links on a periodic four-dimensional box of sides at least four with factors $\exp[-\beta(1-\tfrac12\operatorname{Re}\operatorname{tr}U_p)]$, $\beta\ge0$. Let the temporal length be $n$. Choose $M$ disjoint pairs of temporal lines at distinct non-neighboring spatial sites within each pair. Lines from different pairs may neighbor one another. Transport the second holonomy in each pair to the first basepoint along a fixed spatial path at time zero. Call the resulting SU(2) matrices $U,V$. Insert the product of the weights
$$L(U,V)=\tfrac23\det(I-UVU^{-1}V^{-1})=\tfrac23\det(UV-VU).$$
Both determinants use the fundamental two-dimensional representation. Write $Z^L$ for the modified integral and $Z$ for the original. With $q=3\beta/(3\beta+2)$ and $\tau=q^n\le1/4$,
$$|\log Z^L-\log Z|\le4M\tau.$$

For a cube of side $D$ use for example opposite pairs within consecutive groups of four sites in one spatial direction, omitting leftovers. Do the same at $2D$. When $48000 D^3 q^D\le1$, the two defects differ by at most $1/1000$. Thus a modified defect at most $9/1000$ suffices for the original $1/100$.

## Why it works

**CHECKED.** In unit quaternions $UV-VU$ has vector part $2\mathbf u\times\mathbf v$ and zero scalar part. Its determinant is its squared norm. Thus $0\le L\le8/3$. Two independent Haar quaternions have second moment $I_4/4$ each. Expanding $|\mathbf u|^2|\mathbf v|^2-(\mathbf u\cdot\mathbf v)^2$ gives $(9-3)/16$, hence $\mathbb E L=1$. Independently, Schur averaging over $U$ turns $\operatorname{tr}(UVU^{-1}V^{-1})$ into $|\operatorname{tr}V|^2/2$, of Haar mean $1/2$ by character orthogonality.

Condition on every link except the two temporal lines. No plaquette contains two of these unfixed links, so they are independent under that conditioning. Each link has a translated Haar tilt $e^{\kappa x}$ with real quaternion coordinate $x$ and $\kappa\le6\beta$ by summing the six unit staples. In coordinates before translation the second moment is $(1-c)I_4/4+c e_0e_0^\top$ with $3c=4\mathbb E x^2-1$. Integrate the derivative of $x(1-x^2)^{3/2} e^{\kappa x}$ on $[-1,1]$ against Lebesgue measure. The Haar marginal is proportional to $\sqrt{1-x^2}$, so
$$3c=\kappa\mathbb E[x(1-x^2)]\in[0,\kappa(1-\mathbb E x^2)].$$
The lower bound follows by pairing $x,-x$. Hence $c\le\kappa/(\kappa+4)\le q$. Translation rotates the distinguished axis. Quaternion multiplication is bilinear and multiplication by any unit quaternion is orthogonal. Consequently the second moment of a product of two independent such increments has the same form with anisotropy coefficient the product of their coefficients. Every term with an isotropic factor stays isotropic.

The two holonomies therefore have coefficients $a,b\le\tau$. Since $L$ is quadratic in each variable, its conditional mean contains Haar contribution $(1-a)(1-b)$ and the remaining weight $1-(1-a)(1-b)$ costs between zero and $8/3$ per unit. This gives $1-2\tau\le\mathbb E[L\mid\mathrm{exterior}]\le1+4\tau$. All other insertions are nonnegative and measurable on this exterior. Remove pairs one by one. The logarithm bound follows from $-\log(1-2\tau)\le4\tau$. The cube counts are at most $D^3/2$ and $4D^3$, giving total error $48D^3 q^D$ by the triangle inequality.

## Limits

**CHECKED.** At $\beta=0$ the cost is zero. For $\beta=O(\log D)$ the error tends to zero since $q^D\le\exp(-2D/(3\beta+2))$. For adjacent lines a shared plaquette breaks conditional independence. This paired calculation assumes no line is reused. The graph argument in [edge-harmonics](edge-harmonics.md) handles neighbors and repeated lines with a different degree assignment. [Filtered.lean](../work/Filtered.lean) checks the cross-product polynomial, moment-coefficient inequality, conditional budget arithmetic and one direction of the box implication. Integration, products of laws and logarithms are hand derivations.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED comparison, ARGUED use open. Try the modified integral only if the three squared minors per pair allow an estimate unavailable for $Z$. In a common abelian subgroup every factor vanishes. This distinction alone cannot prove a gap. Tensoring both integrals with an independent gauge-trivial two-state transfer leaves the comparison unchanged and can retain a second slow mode. Reject an argument using only the conditional line comparison. The modified defect and the continuum entrance remain open.

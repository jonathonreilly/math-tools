---
name: Bounding all boundary phases by factoring a signed diagram
does: Turns independent exponent rows and genus zero into a forced boundary relation over arbitrary groups.
use_when: Use signed copies of the same word disks when coefficients between paired slots need not commute.
kind: rigidity
field: Combinatorial group theory
status: proved
checked: Codex checked the Euler and trace counts and derived the extensions to genus and SU(2) angles.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonsingular-systems-of-equations-over-arbitrary-groups-October-5-2026/nonsingular-systems-over-arbitrary-groups.pdf §4, planar surfaces and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kervaire-Theorem-for-Groups-September-24-2026/The-Kervaire-Theorem-for-Groups-September-24-2026.pdf §4, diagram argument
found: 2026-12-28
---

## Statement

**PROVED.** Take a finite list of cyclic words $\prod_{t=1}^{N_i} x_{\nu(i,t)}^{s_{it}}g_{it}$ with $s_{it}\in\{\pm1\}$, $N_i\ge1$, coefficients in any group. Require the signed occurrence rows $A_{ij}=\sum_{t:\nu(i,t)=j}s_{it}$ to be independent over $\mathbb Q$. Form a connected orientable surface from at least one disk bearing these words or their inverses by joining every variable slot in a band to one opposite occurrence of the same variable. Read boundary words $r_z$ in the induced orientations, multiplying the intervening coefficients, inverting and reversing on inverse disks. If genus is zero and all but one of the $q$ boundary words are trivial, the remaining one is trivial.

**CHECKED extension.** In any unitary representation $R$ in a von Neumann algebra with faithful normal tracial state $\tau$, put $h(e^{2\pi it})=\{t\}$. For genus $g$ and arbitrary real $\sum_z\eta_z=0$,
\[
 \sum_z\tau h(e^{2\pi i\eta_z}R(r_z^{-1}))\le q-1+g.
\]
For planar diagrams in SU(2), if the two eigenphases of $r_z$ are $\pm a_z$ turns with $0\le a_z\le1/2$, this implies $a_0\le\sum_{z\ne0}a_z$.

## Why it works

**PROVED.** The imbalance of forward and inverse disks annihilates $A$, so the copy counts are equal, say $k_i$ on each side. Omit unused types and sort by decreasing $k_i$. Put $K=\sum_i k_i$, $b=\sum_i k_i N_i$. On the $2b$ slots let $\sigma$ advance a disk and $\theta$ exchange paired slots. The cycles of $\sigma\theta$ are the boundaries. The graph joining cycles by the pairs is connected since $\sigma\theta,\theta$ generate $\sigma,\theta$. A flow on a spanning tree therefore assigns $\gamma_d=-\gamma_{\theta d}$ summing to $\eta_z$ over slots in cycle $z$.

Weight $\theta$ by $e^{2\pi i\gamma_d}$ to make $\Theta$. Weight $\sigma$ by $R(c_d^{-1})$ to make $S$, where $c_d$ is the corner after slot $d$. At index $t$ on an inverse disk this corner is $g_{i,t-1}^{-1}$. Use a unitary involution $J$ swapping the forward and inverse copies at each index with matrices $X_i$ and $X_i^{-1}$ on the copy coordinates. Then $JSJ=S^{-1}$ and $SJ$ is a trace-zero involution, of [phase](fractional-phase.md) $b/2$.

$J\Theta$ preserves the sign of the variable occurrence. On positive occurrences of variable $j$ it has form $\operatorname{diag}(X_i^{-s_{it}})P_j$ with a fixed weighted pairing permutation. Apply [unitary incidence](unitary-incidence.md) to $-A$ to get at least $K$ fixed directions. Conjugation by $J$ gives the inverse on the other signs. Thus $J\Theta$ is conjugate to its inverse and has phase at most $b-K$. Subadditivity on $(SJ)(J\Theta)$ and the weighted-cycle formula give
\[
 (2b-q)/2+\sum_z\tau h(e^{2\pi i\eta_z}R(r_z^{-1}))\le3b/2-K .
\]
Use $2K-b=2-2g-q$. In genus zero take the left regular representation, choose $-\epsilon$ on the trivial boundaries and balance at zero-indexed boundary $0$. The first $q-1$ contributions tend to one each. The last tends to the untwisted phase from the right, forcing the identity.

**CHECKED.** For SU(2) use normalized trace. If $s=\sum_{z\ne0}a_z<a_0$, choose $-a_z-\epsilon$ on the others and balance at $0$. Their phase costs tend to $1-a_z$ and the exceptional cost to $1/2+s$, exceeding the planar budget by $1/2$. This includes $q=1$.

## Limits

A handle permits one full unit of slack. A once-punctured torus can carry a nontrivial commutator. Rank and the agreement of corresponding corners are essential to the proof. I did not check every topological reduction from a presentation to such diagrams.

## Tried on

- **CHECKED · Yang–Mills (2026-12-28), limited.** The angle test controls a product deterministically. Even scalar commuting rotations can saturate the triangle inequality. Ordinary plaquettes may have dependent exponent rows, and there is no decrease with physical separation.
- **PROVED · Kervaire problem (2026-12-28), worked.** After discarding enclosed components from the inside out, a putative kernel diagram has just the one unknown boundary. The one-variable exponent-one case only needs the mod-two incidence calculation.

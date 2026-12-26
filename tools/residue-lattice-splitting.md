---
name: Splitting a glued lattice by a boundary vector
does: Recover an integral orthogonal summand from a residue condition by absorbing the fractional transfer into one extra direction.
use_when: Two isometric lattices project differently to the same boundary and rational splitting loses torsion.
kind: local-to-global
field: Topology of singularities
status: proved
checked: CHECKED by Codex by hand for the cap sign conditional on transfer, the inverse map at 2 and the cancellation of forms.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ambiently-homeomorphic-isolated-hypersurface-germs-in-C4-with-multiplicities-four-and-five-September-27-2026/paper.pdf §§2, 4, 7–8 and §9, complementary local splittings
found: 2026-12-22
---

## Statement

**PROVED** at degree 4. **CHECKED** algebra for positive integer $k$. Over $R=\mathbb Z_\ell$ with fraction field $Q$ take finite free $D,H,E$ with bilinear forms $s_D,s_H,e$ (the last may be rational). Suppose $P:D\to H$, $T:H\to D$, $PT=kI$, with $T$ adjoint to $P$ in both argument orders. Put $K=\ker P$, $p=I-TP/k$. Given $\tau:E\to R/kR$, give
$$\Lambda=\{(pl,z):l\in D,\ z\in H\otimes E,\ Pl\bmod k=(1\otimes\tau)z\}$$
the rational form $-s_D|_K\perp(s_H\otimes e)$. Suppose $v\in E$ pairs symmetrically with every vector, $e(v,v)=-1/k$, and $c=-k e(v,\cdot)$ is integral and reduces to $\tau$. Then $U=\ker c$ and the map
$$(D,-s_D)\perp(H\otimes U,s_H\otimes e)\longrightarrow\Lambda,\quad(l,u)\longmapsto(pl,Pl\otimes v+u)$$
is a bijective isometry of lattices with the displayed forms.

## Why it works

Since $c(v)=1$, split $z=h\otimes v+u$. The residue forces $h-Pl\in kH$. Replacing $l$ by $l+T((h-Pl)/k)$ keeps $pl$ unchanged and gives projection $h$, even at a prime dividing $k$. Injectivity follows by applying $c$ and then $p$. Adjointness gives $s_D(pl,pl')=s_D(l,l')-s_H(Pl,Pl')/k$. The boundary vector cancels the fraction with the stated minus sign.

**PROVED** geometric input in the paper. With the interface oriented out of the inner piece, a cap $A$ with $\partial A=kb$ closes the inner chain $w$ by $kw-A$. The mod-$k$ Bockstein sends the reduced cap to $[b]$ and its inner image is $T[b]$. The numerator is therefore congruent to $-T[b]$. This explains the sign of $p$. The cone $yz=w^4$ supplies two choices $v_j=b_j/n_j$ with coprime $n_j\equiv1\bmod4$, each usable away from primes dividing $n_j$. Apply a plane isometry on $D$ and identity on the remaining part separately in each splitting.

## Limits

Coprimality yields local coverage only. The reflection in $v_0-v_1$ exchanges directions. Matching its negative spaces cancels spinor norm and determinant on the 1 and primitive fifth-root parts respectively. The paper then invokes CITED strong approximation and Kato's classification. I did not verify the tube isotopies, transfer calculation on the actual page, real signatures or those external results.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no gap use seen. Matching a finite central flux residue would still leave the neutral spectrum uncontrolled.
- ARGUED (2026-12-22) · Untested. For the multiplicity question in ambient dimension three, first test the page and link classification hypotheses. The simple open-book theorem used here requires half-page dimension at least three and cannot directly justify that descent.

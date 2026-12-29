---
name: Recover derived diagrams by projective tests and compactness
does: Detects a finite window from counts of maps and recovers even unbounded diagrams from compatible probes in finite or p-adic settings.
use_when: Cohomology groups alone miss extensions and finite tests must also remember composition.
kind: computation-to-proof
field: Homological algebra
status: proved
checked: CHECKED by Codex — finite kernel count, bottom degree, telescope and compactness by hand
source: https://raw.githubusercontent.com/openai/math/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/paper.pdf §52, Theorem 52.13, Lemma 52.15 and Corollary 52.16, pp. 355–358
found: 2026-12-28
---

## Statement

PROVED. Let $I$ be a finite category, $R=\mathbb Z,\mathbb Z/e$ ($e>1$) or $\mathbb Z_p$ for prime $p$. Work in the derived category of covariant $I$-diagrams of $R$-modules. A test $P$ is a bounded complex of finite sums of the projectives $P_i=R[\operatorname{Hom}_I(i,-)]$. For objects with finite cohomology at each vertex in each degree (finitely generated allowed for $\mathbb Z_p$), the functor
$$X\longmapsto h_X,\qquad h_X(P)=\operatorname{Hom}(P,X)$$
into additive presheaves on the tests is fully faithful. Use precomposition by every morphism of tests.

PROVED finite version. Over $\mathbb Z/e$ let $Z$ have finite cohomology concentrated in $[j,l]$. Given its vertex cohomology orders, finitely many measurements prescribed in advance determine $Z$ up to isomorphism. Measure the orders of $h_Z(P)$ and intersections of kernels of precomposition with maps $P_i[-d]\to P$ for $j\le d\le l$. Apply this to a truncated diagram when only that window is wanted.

## Why it works

CHECKED. To recover maps in the first statement, start with $C_0=X$. At stage $s$ map finitely many shifted representables into cycles generating cohomology at all vertices in degrees $-s$ through $s$. Take their cone $C_{s+1}$. Finiteness of $I$ and noetherianity preserve finite generation. The union of the cones is acyclic, since every fixed degree is eventually killed on every step. The graded inclusions split, and $Q_s=(C_s/X)[-1]$ are tests mapping compatibly to $X$ with colimit quasi-isomorphic to $X$. Tests commute with this filtered colimit under derived Hom. Yoneda identifies natural transformations with $\lim_s h_Y(Q_s)$. The telescope triangle identifies the only kernel with the cokernel of
$$(x_s)\longmapsto(x_s-x_{s+1}|_{Q_s[1]})\quad\text{on }\prod_s h_Y(Q_s[1]).$$
Those groups are finite or finitely generated over $\mathbb Z_p$ by finite term filtration. Give them compact discrete or $p$-adic topology respectively. Any finite subsystem has a solution by backward substitution. Closedness and compactness solve them all. This removes the phantom-map ambiguity.

CHECKED finite search. Enumerate tests with the prescribed cohomology orders in the window. Represent every nonzero class of $H^d(P(i))$ by $P_i[-d]\to P$. Inclusion–exclusion counts the maps outside all their precomposition kernels. A positive result gives injections, hence isomorphisms in the window. Return the good truncation of that test. To bound the search kill cohomology from $l$ down **through $j-1$** by the same cones. The extra step secures injectivity at $j$. An order bound $N$ allows $\lfloor\log_2 N\rfloor$ generators at that vertex. Multiply the next lower order bound at each vertex by the order there of the projectives just added. This recursively bounds all matrix sizes over the finite ring.

## Limits

The full presheaf and the finite counting oracle are different inputs. Plain groups of cohomology miss, for example, the nonzero map $\mathbb Z/p\to(\mathbb Z/p)[1]$ over $\mathbb Z$ from the extension by $\mathbb Z/p^2$. Its induced maps on cohomology all vanish. General finitely generated discrete abelian Hom groups need not be compact. CITED the source obtains counts from normalized lengths using its earlier comparison machinery, which I have not checked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — No direct use. Wilson partition values do not provide the precomposition-kernel counts.

---
name: Odd extension of a projective coloring and rigidity at equality
does: Turn orthogonal support exclusion into a trace-norm extension and force all maximal supports at the dimension threshold to form a mod-two cycle.
use_when: A strict diameter cover has exactly as many labels as the dimension of the ambient symmetric-matrix space.
kind: rigidity
field: Discrete geometry and topology
status: proved
checked: CHECKED by Codex — the support identity, regular preimage splitting and projective power obstruction by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-nine-dimensional-counterexample-to-Borsuks-covering-assertion-September-23-2026/paper.pdf §§2–4, The odd sphere map and Supports at equality, then §§5–6
found: 2026-12-27
---

## Statement

PROVED. For $k\ge2$ let $f:\mathbb{RP}^{k-1}\to\Delta^{m-1}$ be continuous with nonnegative coordinates summing to one. Suppose $S(x)=\{i:f_i(x)>0\}$ is disjoint from $S(y)$ whenever the lines are orthogonal. There is a continuous odd extension $F$ from real symmetric matrices into $\mathbb R^m$ with $F(P_x)=f(x)$ for line projectors, $\|F(A)\|_1=\operatorname{tr}|A|$ and $\sum F_i(A)=\operatorname{tr}A$. Hence $m\ge N_k=k(k+1)/2$.

For smooth $f$, $k\ge3$ and $m=N_k$, let $K$ consist of all subsets of all supports. Every label pair occurs, every facet has $k$ labels, and the sum of **all** facets is a simplicial cycle over $\mathbb F_2$. In particular each ridge belongs to a positive even number of facets. No triangulation assumption is needed. A cover of the line projectors by $m$ sets of Frobenius diameter strictly below $\sqrt2$ gives such a smooth $f$ by open thickening and a subordinate partition of unity, since $\|P_u-P_v\|_F^2=2(1-\langle u,v\rangle^2)$ for unit vectors.

## Why it works

PROVED. For $Q\ge0$ put $E(Q)=k\int H(\sqrt Q\,u)\,d\mu(u)$ for uniform sphere probability, $H(v)=\|v\|^2f([v])$ and $H(0)=0$. Use $F(A)=E(A_+)-E(A_-)$. Isotropy gives the trace. Positivity on an open patch detects exactly the union of supports over the range. Orthogonal ranges have disjoint labels. Projecting the sphere measure with weight equal to the squared projected length contributes $\dim W/k$ on a subspace $W$, so the construction restricts consistently. CITED. Borsuk–Ulam and odd degree give the bound and surjectivity at equality. Prescribe exactly two positive coordinates and all others negative. A positive subspace of dimension two would require three labels, so the two occur together on a line.

For a facet $I$ witnessed by $x_0$, let $s=|I|, a=m-s, h=N_{k-1}$. Restriction to $x_0^\perp$ gives $a\ge h$. A regular interior simplex value on $I$ has compact level $L$ of dimension $k-s=a-h$, inside the affine chart of lines nonorthogonal to $x_0$. There the orthogonal bundles trivialize by projection. Extend on each $x^\perp$ to get $G:L\times S^{h-1}\to S^{a-1}$ odd in the second variable.

CHECKED. A full-support target with positive part $\lambda r$ on $I$ and negative part $(1-\lambda)g$ on its complement ($0<\lambda<1$, $r$ the chosen positive probability vector and $g$ a strictly negative unit $\ell^1$ vector) has nonsingular preimages. Any kernel line would have no label. The positive subspace is a line since any plane meets $x_0^\perp$. Hence preimages split as $\lambda P_x+(1-\lambda)B$ with $x\in L$ and $B$ negative definite of trace norm one on $x^\perp$. This identifies the fiber with $G^{-1}(g)$. For regular $g$, local coordinates of mass, line and normalized negative part give surjectivity of the derivative by first fixing mass and $r$, then varying on their kernel. Thus this count is odd.

CITED. Sard supplies regular values. On projectivizing the second variable, the target cover class pulls back from $\mathbb{RP}^{h-1}$ alone. If $a>h$ its $(a-1)$st power vanishes, contradicting the odd count (one lift over $g$ per quotient preimage). Hence $s=k$. Each point of the finite level now contributes odd degree, so $|L|$ is odd. The pushforward of the projective fundamental class has coefficient one on each facet by local degree.

## Limits

This expands the library's odd-spectral-extension entry with the equality argument from the manuscript. The smoothness near full-support preimages suffices. Arbitrary color classes merely avoiding orthogonal pairs may have diameter supremum $\sqrt2$. I used the cited topological results without formal replay.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. Orthogonal flux vectors can have overlapping positive coordinate densities, defeating the support hypothesis.
- Borsuk diameter problem (2026-12-27) · PROVED application. For $k=4$ the ten-label equality case contradicts the complementary triangle systems in [complement-transport](complement-transport.md). A finite net alone does not preserve the strict gap needed for thickening.

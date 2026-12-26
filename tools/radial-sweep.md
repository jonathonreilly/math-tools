---
name: Transverse mass from a radial sweep
does: Obtain a sharp first variation inequality on a metric cycle by bounding the joint time and space determinant.
use_when: A filling competition gives control of mass lost under deformation but there is no ambient normal bundle.
kind: comparison
field: Metric currents
status: proved
checked: CHECKED by Codex by expanding the two determinants and deriving the inverse-square cutoff bound. Chart mass identities and current compactness taken from the paper.
source: [Positive extremizer and normalization](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-integral-fillings-in-CAT%280%29-spaces-September-23-2026/build/sections/02-currents.tex#L230-L302) · [Radial variation and two-cycle base](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-integral-fillings-in-CAT%280%29-spaces-September-23-2026/build/sections/03-radial.tex) · [Small-set replacement](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-integral-fillings-in-CAT%280%29-spaces-September-23-2026/build/sections/04-sobolev.tex#L35-L110)
found: 2026-12-22
---

## Statement

PROVED · Let $A$ be an integral $n$-cycle, $n\ge2$, of mass $m>0$ in a compact CAT(0) space $Y$. Write $\mu=\|A\|$, $V$ for least integral filling mass, $q=(n+1)/n$. Suppose
$$
c(m^q-\mathbf M(B)^q)\le V(A-B)\quad\text{for all integral }n\text{-cycles }B,\qquad cq m^{1/n}=1/n .
$$
With $D$ the tangential differential in Euclidean metric charts, every pole $y\in Y$, $r=d(y,\cdot)$ and Lipschitz $g\ge0$ satisfy
$$
\int(ng+rDr\cdot Dg)\,d\mu\le n\int rg\sqrt{1-|Dr|^2}\,d\mu .
$$

## Why it works

Maximize $V(B)-c\mathbf M(B)^q$ if its supremum is positive. The linear cone bound bounds masses and compactness, filling continuity and lower semicontinuity give attainment. Subadditivity gives the premise. Rescale lengths to normalize $m=((n+1)c)^{-n}$.

Move $x$ along $[y,x]$ to fraction $\lambda=1-tg(x)$ for $0\le t\le h$ small. In orthonormal chart coordinates put $\alpha=Dr$, $\gamma=Dg$. CAT(0) triangle comparison bounds the full squared differential by
$$
\lambda^2(I-\alpha\alpha^\top)+(\lambda\alpha-tr\gamma-rg\,dt)^{\otimes2},
$$
with the first term spatial. CHECKED · The time row forces both factors of $rg$ in the determinant, leaving $\lambda^{2n}\det(I-\alpha\alpha^\top)$. The swept mass is at most $h\int rg\sqrt{1-|\alpha|^2}$ since $\lambda\le1$. Setting $dt=0$ first gives the endpoint volume factor $1-h(ng+r\alpha\cdot\gamma)+O(h^2)$ by half the trace. The sweep fills the difference. Insert both bounds into the premise and divide by $h$.

For $n=2$ test $\max(r,\epsilon)^{-2}$ at a pole of lower density at least one, avoiding charged levels. Outside the ball the surplus is $2b-2b^2\le1/2$ with $b=\sqrt{1-|Dr|^2}/r$. Inside the deficit is at least $(2-2\epsilon)/\epsilon^2$. Thus $2\pi\le m/2$.

## Limits

The volume bound uses exact chart mass with the metric determinant. Separate Lipschitz bounds would erase the square root. In higher dimensions the induction also needs sharp filling one dimension down. For a piece of mass $a\le m/2$ replace it by a filling of its boundary of mass $d$. If $d<a$, a coarse bound $V(C)\le K\mathbf M(C)^q$ gives $cq(m/2)^{1/n}(a-d)\le K(2a)^q$. Hence $d\ge a-nK2^{1+2/n}a^q$. This recovers the small-set Euclidean coefficient up to vanishing error.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. On compact link spaces a global radial contraction with the stated unequal-fraction comparison already fails on a circle. A chart restriction would need a bound on mass crossing its cut locus.
- ARGUED · For sharp filling beyond proper spaces, test whether almost extremizers yield the same infinitesimal inequality. A fixed additive error diverges after division by $h$.

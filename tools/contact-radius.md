---
name: Certify a whole neighborhood from a contact polar
does: Converts a one-sided linear margin modulo rotations into an explicit exclusion radius, including changes of contact graph.
use_when: A global search keeps subdividing cells arbitrarily close to a known optimal configuration.
kind: rigidity
field: Projective codes and spherical optimization
status: proved
checked: Codex derived the growth inequality and checked the strict numerical margin given the reported polar bound. Vertex enumeration and the global certificates were not replayed.
source: https://doi.org/10.5281/zenodo.25641089 Main §6, p. 6 and witness supplement, Statement 33, pp. 15–16.
found: 2026-12-28
---

## Statement

**PROVED.** Let $X=(x_i)$ be unit representatives of finitely many real lines with coherence $c=\max_{i<j}|x_i\cdot x_j|\in(0,1)$. Select any subset $F$ of contacts. On product tangents define
$$
(Jt)_{ij}=\operatorname{sign}(x_i\cdot x_j)(t_i\cdot x_j+x_i\cdot t_j),\quad ij\in F .
$$
Suppose $\max_F Jt\ge k\|t\|$ for every tangent orthogonal to the infinitesimal rotations, with $k>0$. Norms are product Euclidean. Align a unit tuple $Y$ by minimizing $r=\|Y-X\|$ over rotations, permutations and individual signs. Its coherence is at least
$$
c+kr-\tfrac12(1+c+k)r^2 .
$$
Thus $0<r<2k/(1+c+k)$ excludes every competitor with coherence at most $c$.

## Why it works

**CHECKED.** Put $d_i=y_i-x_i$ and $t_i=d_i+\|d_i\|^2x_i/2$. Unit length gives $d_i\cdot x_i=-\|d_i\|^2/2$. Differentiating the optimal alignment against skew matrices shows $t$ is perpendicular to rotations. The triangle inequality gives $\|t\|\ge r-r^2/2$. On each selected pair expand the signed product. Removing the radial corrections costs $c(\|d_i\|^2+\|d_j\|^2)/2$, and the cross term costs at most $(\|d_i\|^2+\|d_j\|^2)/2$. Take the best linear row. The original signs provide lower bounds even for a new contact pattern.

**PROVED.** In the rotation-free tangent space enumerate vertices of the bounded polytope $Jt\le\mathbf1$. An upper bound $B$ on all vertex norms gives $k=1/B$ by convexity and scaling. If $J$ maps isomorphically onto $w^\perp$ for one strictly positive stress $w$, the output polytope is a simplex. Pull back just $\mathbf1-(\sum w_j/w_i)e_i$ for each $i$.

**CHECKED.** With the paper's $k=0.014227131321795$, $c<0.77$ and $R=0.015932$, the margin $2k-(1+0.77+k)R$ exceeds $0.0000279$. This checks the last substitution only.

## Limits

**CHECKED.** Full column rank alone allows a nonzero direction with every derivative nonpositive. That makes the polytope unbounded. The local radius alone gives no comparison with distant configurations.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no use seen for the partition ratio.** A flat holonomy deformation surviving the gauge quotient kills a strict margin for a plaquette objective. One can test that on commuting periodic links.
- **ARGUED · Open spherical packing and kissing-number problems.** Use sharpness at a conjectured isolated code to close equality cells. A continuous family of equally good codes precludes the hypothesis.

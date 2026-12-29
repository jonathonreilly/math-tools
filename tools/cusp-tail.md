---
name: Certifying a boundary layer of an optimal mesh
does: Replace a long constrained mesh by a semi-infinite convex energy and certify its first gap and cost from one trial prefix.
use_when: The bulk spacing is uniform but a singular endpoint contributes a summable correction of the same order as one cell.
kind: computation-to-proof
field: Calculus of variations
status: proved
checked: Codex checked the rescaling, tail integral, strong convexity and residual constants by hand. The reported 4096-cell computation was not replayed.
source: https://github.com/Lunariax259/discrete-brachistochrone-research/blob/f70516a9ea5115ff0dbd579a17f7ddbb240b42a3/cycloidal-ramps.pdf §§2–4 and 6, Theorem 5 and Proposition 7, pp. 3–5, 7
found: 2026-12-28
---

## Statement

**PROVED.** Set $A=1/96,\ C=1/1152,\ \alpha\ge0$. For $d_j\ge0$ write $M_j=\alpha+\sum_{i<j}d_i+d_j/2$ and
$$
 J(d)=\sum_{j\ge1}\left[A(d_j-1)^2(d_j+2)+C d_j^5/M_j^2\right],
$$
using zero at $M_j=0$. Its unique minimizer $d^*$ has $1/2<d_j^*<3/2$, $d_j^*-1=O((\alpha+j)^{-2})$. Write $K=\min J$. For any $N\ge1$, $x_i\ge1/2$ through $N$, $s=\alpha+\sum_{i\le N}x_i\ge1$, take the prefix cost $P$, derivatives $p_i=\partial_iP$, and
$$
 W=\sum_{i\le N}(|p_i|+C/s^2)^2+\frac{25 C^2}{3s^3}.
$$
Then
$$
 |x_1-d_1^*|\le\sqrt{W/A},\qquad
 P+C/s-C/(9s^3)-W/(4A)\le K\le P+C/s .
$$

## Why it works

**CHECKED.** The unit sequence costs at most $C\pi^2/2$, forcing each minimizing gap within $\pi/\sqrt{48}<1/2$ of one. Compactness on prefixes and nonnegative costs give existence. The singular term is jointly convex in gap and midpoint by its Hessian. Strict convexity of the cubic gives uniqueness. In the stationarity equation $3A(d_i^2-1)$ is balanced by local terms $O(M_i^{-2})$ and later terms bounded by a constant times $\sum_{j>i}M_j^{-3}$, yielding the decay.

Append ones to the trial. The omitted prefix derivatives cost at most $2C\int_s^\infty t^{-3}dt$. Later gradient magnitudes are at most $5C/M_j^2$, using $2\sum_{k\ge1}(M_j+k)^{-3}\le M_j^{-2}$. Convex midpoint comparison bounds the squared norm by $W$. At trial value $x$ the cubic tangent remainder at $y$ is $(y-x)^2(y+2x)$, giving $Ar^2-\sqrt W r$ for the energy increment at distance $r$ to the minimizer. Complete the square. The integral of $t^{-2}$ over a unit cell exceeds its midpoint value by $1/[4M^2(M^2-1/4)]\le1/(3M^4)$, giving the displayed tail.

## Limits

**PROVED** for ideal lossless cycloid chords with angle interval $0\le a<b\le B<2\pi$, $b-a\ge\ell>0$, speed $2\sqrt{gR}\sin(a/2)$ at release and time unit $\sqrt{R/g}$. Put $H=(b-a)/n,\alpha=a/H$. Excess over smooth time is optimally $nAH^3+H^3 K+O(H^4)$. The local delay for gap $h$ and midpoint $m$ is $Ah^3+Ch^5/m^2+O(h^5)$ uniformly. The linear term of the cubic cancels by the finite length constraint. Copy half the minimizing prefix and spread its bounded mismatch uniformly over the remaining gaps. The normalized repair costs $O(1/n)$. Without a summable drift this order needs a new argument.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED, untested.** A variational schedule of blocking steps could use this only with a proved convex cost and summable derivative tail. Reject if a marginal mode gives logarithmically growing prefix drift. No such Wilson energy derived.
- Discrete brachistochrone (2026-12-28) · **PROVED** for chords constrained to the cycloid. It does not solve the free-vertex problem.

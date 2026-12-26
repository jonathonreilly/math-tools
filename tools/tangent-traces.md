---
name: Polynomial recovery on a cut with a collapsed tangent
does: Recover all positive angular modes in finite-measure norms using products of two first integrals.
use_when: The observable coordinates nearly equal a position times one minus a phase and the phase itself.
kind: local-to-global
field: Geometric inverse problems
status: proved
checked: CHECKED the pole separation, the approximation contraction and the obstruction at the collapsed fibre.
source: https://arxiv.org/pdf/2612.40316v1 §§5.4–6.3, (8)–(10) and Lemmas 5–6, pp. 10–13
found: 2026-12-26
---

## Statement

**PROVED** (trace form). Let $K=I\times\overline{\mathbb D}$ with $I$ a compact real interval, and $A,B$ complex $C^2$ functions holomorphic in the disc variable $u$. Suppose $A(s,1)=A_*$ and $B(s,1)=B_*$ are constant, $B(s,0)=0$, and $(A,B)$ is sufficiently $C^2$ close to $(s(1-u),u)$. For any finite positive measure on $I\times(\partial\mathbb D\setminus\{1\})$, $1\le p<\infty$, and integers $k\ge m\ge0$, every $\phi(s)u^k$ with continuous $\phi$ belongs to the $L^p$ closure of $B^m P(A,B)$ for complex polynomials $P$.

A sufficient quantitative reading of closeness is
$\|(B_*-B)/(1-u)-1\|_\infty<1/5$, $\|B/u-1\|_\infty<1/2$ and $\operatorname{Lip}(F-\mathrm{id})<1/[2e(4+1/\sqrt\pi)]$ in max norm, with $F=((A-A_*)/(B_*-B),B)$ after continuous division. **CHECKED** below.

## Why it works

1. **CHECKED.** Dividing both differences by $1-u$ costs one derivative by the fundamental theorem of calculus on a segment. For $\eta>0$, $\Re(1-u)\ge0$ gives $|\eta+B_*-B|\ge(1/\sqrt2-1/5)(\eta+|1-u|)$. The whole outward pole ray misses $B(K)$. **CITED** Runge approximation therefore allows a polynomial reciprocal on $B(K)$. The regularized first coordinate stays bounded and converges away from $1$. Dominated convergence puts every polynomial in $F$ in the desired unweighted closure.
2. **PROVED, CHECKED.** To invert $F=\mathrm{id}+E$ inside its uniform polynomial algebra, suppose $(a,b)$ in that algebra approximates $(s,u)$ within $r>0$. Extend $E$ constantly past the interval ends and subtract from $F$ the Gaussian average of $E(y,b/(1+2r))$ with density $e^{-(a-y)^2/r^2}/(r\sqrt\pi)$. This belongs to the algebra by Taylor expansion in both arguments. The kernel has integral one and absolute value at most $e$ times the real Gaussian since $|\Im a|\le r$. Mean real displacement costs $(1+1/\sqrt\pi)r$, disc shrinkage at most $3r$. The new error is at most $r/2$. Iterate. Radial dilation and Taylor expansion now give all continuous functions holomorphic in $u$.
3. **CHECKED.** Apply this to $\phi u^{k-m}/(B/u)^m$ and multiply back. The factor $B^m$ preserves the mode cutoff under products. In the paper it makes the angular mean zero throughout the cap before taking limits on the cut.

## Limits

Uniform recovery of $s$ is impossible on a nondegenerate interval since every polynomial has constant trace at $u=1$. A measure charging two distinct points of that fibre already defeats general $L^p$ recovery. There is no bound here on polynomial coefficients. I did not check the metric construction of the first integrals or the global continuation theorem.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** A tempting extension from scalar tests to a dense field domain fails without separating coordinates. If two positive-weight components have the same scalar data and different target fields, no such approximation can work. The paper supplies no separating pair for Wilson fields.

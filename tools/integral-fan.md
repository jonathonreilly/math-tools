---
name: Finite reconstruction from integral convex slopes
does: Recover infinitely many homogeneous truncation profiles from a common bounded rectangle of rational directions.
use_when: Convexity is available on Farey triples, grid values are integral after scaling and the two tails have bounded slopes and intercepts.
kind: computation-to-proof
field: Convexity and Heegaard Floer theory
status: proved
checked: Codex checked grid rigidity, the numerator and denominator bounds, and strict rounding at the longitude.
source: [A finite set of Dehn fillings determines ungraded Heegaard Floer homology](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.62/finite-dehn-fillings.pdf) · §2 Lemma 2.2, §3 Lemma 3.1, §§4–5 pp. 6–8, Lemma 4.2
found: 2026-12-29
---

## Statement

PROVED core. Let each finite convex function $g_c:\mathbb R\to\mathbb R$ satisfy $p g_c(q/p)\in\mathbb Z$ for integers $p>0,q$, with
$$S_c|x|-C-B\le g_c(x)\le B+S_c|x|,\qquad 0\le S_c\le S,\quad B,C\ge0.$$
Every profile is piecewise affine with integral slopes and intercepts. If $S>0$ every reduced breakpoint $q/p$ satisfies $1\le p\le2S$, $|q|\le2B+C$. Thus values there and known tail slopes $\pm S_c$ determine the profiles (use zero as an extra sample if needed). If $S=0$ each is constant.

PROVED application. For a rational homology solid torus take a lattice basis $\mu,\lambda$ with $\lambda$ primitive rational longitude, $h=|H_1(M(\mu);\mathbb Z)|$. For nonlongitudinal primitive $v=p\mu+q\lambda$, $p>0$, set $K_c(v)=\sum_j\min(c,j)m_j(v)$ for finite $U^j$-block multiplicities of minus Floer homology over $\mathbf F_2$. Use $g_c(q/p)=K_c(v)/p$, $B=\sum j m_j(\mu)$. Generic twisted longitude block lengths $l_i$ give $S_c=\sum\min(c,l_i)$, $S=\sum l_i$, $T=\max(\{0\}\cup\{l_i\})$, $C=Th$.

## Why it works

CHECKED. At differentiability points the mesh-$1/n$ slopes are integers converging to the derivative. Monotonicity and boundedness force finitely many slopes. Each affine interval contains grid points for every large $n$, forcing its intercept integral. At $x=q/p\ge0$ the jump $m_+-m_-$ is divisible by $p$. The left support has intercept at most $B$, giving $q\le(m_+-m_-)x\le(S_c-m_-)x\le2B+C$. Reflect for negative slopes.

CITED surgery triangle gives convexity by consecutive unimodular triples $x+y=nv$. PROVED in §§3–5. For $J_c(v)=ch|p|+2K_c(v)$ the generic value at $\lambda$ is $2S_c$ in the extended seminorm. Thus $|J_c(\mu+N\lambda)-2NS_c|\le J_c(\mu)$. Choose $N>J_c(\mu)$ and round after division by $2N$. A single such evaluation at the largest order in a batch works downwards. First equality $S_c=S_{c-1}$ with $S_0=0$ gives $T=c-1$. Recover each multiplicity by $2K_j-K_{j-1}-K_{j+1}$ with $K_0=0$.

## Limits

The generic longitude value need not be its ordinary homology rank. Equality at the rounding threshold can tie. The profile argument needs exact grid integrality. I did not audit generic twisted torsion or the Floer surgery input.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, failed for Wilson free energy. Convexity of individual log partitions gives neither convexity of the signed defect nor integer mesh slopes. Without quantization, finitely many rays need not see all corners.

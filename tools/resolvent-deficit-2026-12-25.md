---
name: Overlap penalty for a Parseval frame and a Dirichlet resolvent bound
does: Bound simultaneous frame leakage from below and convert the plane-wave penalty to a free resolvent remainder.
use_when: A trace bound drops two positive errors even though the restricted modes overlap.
kind: bound
field: Spectral geometry
status: proved
checked: CHECKED the Parseval reduction by hand and the real scalar surplus in Lean, frameBound in work/Trace.lean (assistant)
source: https://mathpreprints.org/ZKVKP.CFLVJ/v2.pdf Proposition 2.1, (2.4)–(2.5), §2.2 and Corollary 2.3, Lemma 3.1 and §4.1 (4.1) · Prior library source at https://hexagonmath.org/2612.08079v1 §2 Proposition 2.1, §3 Lemma 3.1 and §4.1 equation (4.1)
found: 2026-12-26
---

## Statement

PROVED for restricted plane waves. CHECKED general form. Let $(u_p)$ be a measurable Parseval frame in a separable Hilbert space, so $\int|\langle u_p,f\rangle|^2 dp=\|f\|^2$. Let $I,O$ be disjoint measurable index sets and $a(p),b(q)$ finite nonnegative weights there. Every positive contraction $\gamma$ satisfies
$$\int_I a\langle u_p,(1-\gamma)u_p\rangle dp+\int_O b\langle u_q,\gamma u_q\rangle dq
\ge\int_I\int_O\frac{ab}{a+b}|\langle u_p,u_q\rangle|^2dq\,dp,$$
with zero weight if $a+b=0$.

**Dirichlet application.** PROVED. Let $\Omega\subset\mathbb R^d$ be open of finite positive volume, $d\ge2$. For its Dirichlet eigenvalues $\lambda_j$, $\Lambda>0$, $\sigma\ge1$, write $L_{\sigma,d}=(2\pi)^{-d}\int(1-|p|^2)_+^\sigma dp$. With the full-space Laplacian,
$$\sum_j(\Lambda-\lambda_j)_+^\sigma\le L_{\sigma,d}\Lambda^{\sigma+d/2}\langle1_\Omega,(1-\tfrac{d+2}{12\Lambda}\Delta)^{-1}1_\Omega\rangle.$$

## Why it works

CHECKED. Replace each contraction in its own expectation by its square, apply Parseval and keep only cross terms. The two resulting matrix elements $X,Y$ add to the overlap. The surplus after multiplying by $a+b$ is $|aX-bY|^2$. For two identical vectors $1/\sqrt2$ in dimension one, $a=b=1$ gives left side $1/2$ and right side $1/8$, illustrating the loss. Zero overlap and exact projection give equality. The source takes $u_p=(2\pi)^{-d/2}e^{ipx}$ restricted to a set of finite volume and weights given by distances in energy below and above the cutoff.

**Dirichlet application.** Set $u_p=(2\pi)^{-d/2}1_\Omega e^{ipx}$ and $\gamma$ the spectral projection below $\Lambda$. For $\sigma=1$ the classical deficit is the sum of the inside vacancies $a\langle u_p,(1-\gamma)u_p\rangle$ and outside occupations $b\langle u_q,\gamma u_q\rangle$ integrated with $a=\Lambda-|p|^2>0$, $b=|q|^2-\Lambda>0$. Resolve squared norms by the frame and retain opposite-side pairs. CHECKED. Their two amplitudes add to $\langle u_p,u_q\rangle$. Minimizing $a|z|^2+b|P-z|^2$ gives $ab|P|^2/(a+b)$, sharper than $\min(a,b)|P|^2/2$ in the earlier spectral-surface entry.

At unit scale integrate $ab/(a+b)$ over $|p|<1<|p+k|$ to obtain $W(|k|)$. The paper slices perpendicular to $k$, reducing $1-W(2y)/W(\infty)$ to $g(y)=H(y)/(yH'(0))$ for $H(y)=\mathrm{pv}\int_{-1}^1(1-t^2)^{(d+3)/2}/(y-t)\,dt$. Integration by parts gives $y(1-y^2)g'+(1+Dy^2)g=1$, $D=d+2$. CHECKED. Substituting $u=(1+Dy^2/3)^{-1}$ leaves residual $2D(1+D/3)y^4u^2/3\ge0$. Multiply $u-g$ by $y|1-y^2|^{-(D+1)/2}$. The product increases from zero below one and decreases to zero above one. Thus $g\le u$. Rescaling $y=|k|/(2\sqrt\Lambda)$ and Plancherel give the resolvent. For $\sigma>1$ integrate the order-one inequality against $\sigma(\sigma-1)(\Lambda-t)^{\sigma-2}dt$ on $(0,\Lambda)$ using monotonicity of the multiplier.

## Limits

No gain if the two classes are orthogonal. CHECKED the rational differential comparison and rescaling. I did not independently rederive the full slice integral or check the Bessel and low-index arguments for the discrete sums. This controls a mean, with no individual eigenvalue bound of Pólya strength asserted here.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Open as a falsifier. On a gauge-invariant time slice use two overlapping families of projected trial states. If both leakage budgets are small for the same positive contraction, a single overlap integral exceeding their sum rules it out. A cutoff-dependent frame constant kills a proposed uniform gain.
- Pólya’s individual Dirichlet eigenvalue conjecture (2026-12-26) · ARGUED · Try the defect at two nearby energy cutoffs. A Riesz-mean remainder alone need not control the pointwise counting function. Open.

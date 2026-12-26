---
name: Infinitely many rotations at bounded quadratic cost
does: Use decreasing tail radii to switch to arbitrarily fine orthogonal coordinates with a uniform weighted derivative budget.
use_when: Each stage costs a large derivative but is multiplied by a vanishing amplitude and errors add in squares.
kind: multiscale
field: Hilbert space geometry
status: proved
checked: Codex checked the two integrals, telescoping inequality, derivative losses and inverse-tail cancellation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Lipschitz-Equivalent-Separable-Banach-Spaces-Need-Not-Be-Linearly-Isomorphic-September-24-2026/paper.pdf §5, common budget for motion, finite approximants and onto limit
found: 2026-12-26
---

## Statement

PROVED (budget in the form used). On a real Hilbert space M suppose $r_n\downarrow0$ pointwise are nonnegative $\sqrt3$-Lipschitz functions, $C^1$ where positive. Put $a_n^2=r_n^2-r_{n+1}^2$. In mutually orthogonal stage subspaces within block $U_n$, let $W_{n,k}:M\to U_n$ be $C^1$ unit fields for $0\le k\le n$, stage zero constant, with derivative norms ≤ $L_k<\infty$ uniformly in n. For $c=1/100$ one can interpolate successive fields by quarter turns, obtaining $C^1$ unit vectors $w_n(x)$ with
$$
 \sum_n a_n(x)^2\|Dw_n(x)\|^2\le c^2 .
$$
For each fixed k, near any fixed input all sufficiently late n use only stages ≥ k. The budget construction works for any c>0.

## Why it works

CHECKED. Take $\gamma(r)=c/(r\log(1/r))$ for $0<r<e^{-2}$, zero above. Its integral diverges at zero but $\int 2r\gamma^2\,dr=2c^2\int_2^\infty t^{-2}dt=c^2$. Choose successive disjoint compact transition intervals descending to 0. Start the kth low enough that $\gamma/2\ge L_{k-1}+L_k$, then extend down until a smooth angle changing by $\pi/2$ fits under $|\theta'|\le\gamma/(2\sqrt3)$. Combine adjacent fields with cosine and sine. Stop at stage n near zero. The chain rule at $r_n(x)>0$ costs ≤ $\gamma(r_n)$. Monotonicity charges each term to $\int_{r_{n+1}}^{r_n}2r\gamma^2\,dr$. At zero the weight vanishes. Continuity of a single late radius and monotonicity in n give the neighborhood assertion.

PROVED. For $x=(u,v)\in(\bigoplus U_n)_2\oplus_2\ell_2$ take $a_n^2=\|u_n\|^2+\|u_{\lceil n/2\rceil}\|^2+|v_{\lceil n/2\rceil}|^2$, $r_n^2=\sum_{j\ge n}a_j^2$. Keep the component perpendicular to $w_n$, filling even scalar positions $2m$ from $\langle w_m,u_m\rangle$ and odd ones $2m-1$ from $v_m$. For finitely many moving slots, differentiating the output vector, incoming scalar and outgoing scalar costs $2c+c+c$ beyond the frozen isometry. With finite-dimensional blocks, fixing the output beyond twice the moving range leaves a proper local diffeomorphism between equal-dimensional Euclidean fibers, hence a bijection. Apply the derivative bound to the inverse only now. For target y the frozen inverse tail squared from s is
$$
 \sum_{n\ge s}\|y_n\|^2-\sum_{s\le n\le2s-2}|\langle w_n,y_n\rangle|^2 .
$$
Indeed incoming odd and even indices cover exactly $n\ge2s-1$. This uniform tightness gives convergent inverse subsequences, so the pointwise limit remains onto with distance factors $1\pm4c$.

## Limits

No linear variation budget follows. Restricting the available interval to $[a,b]$ with $a>0$ bounds angle variation by $(\int_a^b2r|\theta'|^2dr)^{1/2}\sqrt{\log(b/a)/2}$. I did not verify every smooth grid choice for separating distinct inputs.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · Open as a test of multiscale comparisons. Try varying the basis for the *same* vacuum-subtracted transfer contribution on the two tori, charging only squared off-diagonal changes against actual decreasing tail energies. Check the first variation of the paired trace error before summing. A nonzero linear cost, a volume factor in the energy or a fixed logarithmic interval for the required changes kills this use. A pure unitary basis change preserves the trace exactly and cannot itself yield a gap. No Wilson energy identity established.

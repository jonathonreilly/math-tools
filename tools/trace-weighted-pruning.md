---
name: Pruning with the periodic trace measure
does: Converts a Poincaré estimate on a retained region and its probability on a periodic bridge into contraction of the entire excited trace.
use_when: A restricted gap is available but a small exceptional set could carry slow eigenfunctions.
kind: decay-and-gaps
field: Reversible transfer operators
status: conditional
checked: Codex derived two forms by hand and kernel-checked the finite spectral sum and conditional scalar iteration in Lean 4.37.1.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-typical-start-upper-bound-for-low-temperature-SK-Glauber-dynamics-September-24-2026/paper.pdf §7, retained sets · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-spectral-gap-throughout-the-high-temperature-Sherrington-Kirkpatrick-phase-September-24-2026/main.pdf §2, squared tests · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Functional-universality-of-critical-SK-autocorrelations-October-5-2026/critical-sk-autocorrelations.pdf §7, summing over sources. The combined bound below is derived here.
found: 2026-12-22
---

## Statement

**ARGUED · synthesis.** None of the three papers states this transfer estimate. Their contributions are pruning, changing the measure to follow a squared test, and summing before bounding. Let $P$ be a compact reversible Markov operator on $L^2(\pi)$ for a probability $\pi$, with spectrum in $[0,1]$, and let $t,v$ be positive integers with $N_t=\operatorname{Tr}(P^t)<\infty$. Put $s_t=N_t-1$. Let $G$ be measurable with $g=\pi(G)>0$ and set
\[
 b_t=\operatorname{Tr}(1_{G^c}P^t)/N_t,\qquad
 m_t=\langle 1_G,P^t1_G\rangle/g .
\]
In the trace, $1_{G^c}$ denotes multiplication. Suppose for some $0<\gamma\le1$ every real $f$ satisfies
\[
 \langle f,(I-P^v)f\rangle\ \ge\
 \gamma\left(\int_G f^2\,d\pi-\frac{(\int_G f\,d\pi)^2}{g}\right).
\]
It suffices to check the nonzero eigenmodes of $P$. A gap for the chain on $G$ that holds on proposed exits suffices too, since the full energy contains its unnormalized edge integral. Then
\[
 s_{t+v}\le [1-\gamma(1-b_t)]s_t+\gamma(b_t+m_t-1)
 \le[1-\gamma(1-b_t)]s_t+\gamma b_t.
\]

## Why it works

**CHECKED · spectral calculation.** For orthonormal real eigenfunctions $\phi_i$ with eigenvalues $\lambda_i>0$, use weights $\lambda_i^t$. Summing the left sides gives $N_t-N_{t+v}$. The first term on the right sums to $(1-b_t)N_t$, the second to $m_t$ by expansion of the indicator. All sums converge by the trace hypothesis. The projection costs at most one since $m_t$ is the probability to return to $G$ from $\pi(\cdot\mid G)$. This includes the constant mode on both sides.

**CHECKED · an integral calculation.** For $t=2u$ let $k_u(x,y)$ be the kernel of $P^u$ relative to $\pi$. Test the full form with $f_y=k_u(\cdot,y)$ and integrate against $\pi(dy)$. The squared norm integrates to the Hilbert–Schmidt norm squared $N_t$, and the cross term to $N_{t+v}$ by convolution. The retained squared norm is the mass of the diagonal on $G$. The mean correction is $\|P^u1_G\|^2/g$. Use the convolution diagonal, since an arbitrary almost-everywhere kernel version has no prescribed diagonal. For an ordinary symmetric transfer kernel with ground-state normalization the diagonal law is exactly the one-time marginal of the periodic path of length $t$.

## Limits

**CHECKED · counterexample.** Take two sectors with stationary weights $(1-a,a)$, $0<a<1/2$. At each step refresh the sector from that law with probability $\epsilon\in(0,1)$, and independently refresh a fair sign every step. Keep the common sector with both signs. The chain censored there has gap $1-\epsilon a$, yet $s_t=(1-\epsilon)^t$. For fixed $t$, as $a,\epsilon\downarrow0$,
\[
 \pi(G^c)=a\longrightarrow0,\qquad
 b_t=\frac{a+(1-a)(1-\epsilon)^t}{1+(1-\epsilon)^t}\longrightarrow\frac12 .
\]
Indeed the only nonconstant nonzero eigenvalue is $1-\epsilon$ and its normalized mode puts squared mass $1-a$ on the rare sector. Replacing $b_t$ by the stationary probability fails. Neither testing a few observables nor discarding topological sectors controls this trace.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · open.** Use one physical time block for $v$. Bound $b_t$ under the periodic Wilson law and test the retained inequality first on a center-odd winding loop. The four rectangles, time budget, countertests and Lean scope are in [coverage.md](../coverage/openai.md). The manuscripts supply neither Wilson input.
- **ARGUED · Low-temperature spin glass mixing (2026-12-22) · untested.** Compare a balanced-cut estimate with the return probabilities from discarded valleys. A large trace fraction from those valleys prevents upgrading typical-start bounds this way.

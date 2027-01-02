---
name: Recovering a spectral edge from finite-volume atoms
does: Convert finite-size transform accuracy and a polynomial atom floor into uniform edge mass and a gap test.
use_when: Extreme points can disappear under weak convergence and the approximants have countable spectra.
kind: decay-and-gaps
field: Lee–Yang theory
status: proved
checked: CHECKED by Codex by hand including the dyadic direction and the borderline inverse moment and a sharpness example at d = 3
source: https://doi.org/10.5281/zenodo.25649205 pp. 5–10, Lemmas 3.1 and 4.1, equations (3.6)–(4.12)
found: 2026-12-26
---

## Statement

PROVED for \(d=3\) in the paper. CHECKED parameterized form. For each member of a family let positive measures \(\mu_L\) on \([0,1]\) tend weakly to \(\mu\), all masses at most M. L runs over large integers. Write \(b_L,b\) for upper support endpoints and suppose \(b\ge b_0>0\) and all measures are nonzero. Whenever \(b_L\ge b_0/2\), assume \(\mu_L\{b_L\}\ge c L^{-d}\), \(d>0\). Assume
\[
 \sup_{\deg P\le\alpha L,\ \|P\|_{[0,1]}\le1}
 |\textstyle\int P\,d(\mu_L-\mu)|=o(L^{-d})
\]
uniformly in the family, with fixed positive constants. Under the stronger error bound \(O(e^{-\gamma L})\), \(\gamma>0\) fixed, one obtains for large L and small \(\delta>0\)
\[
 |b_L-b|\lesssim(\log L/L)^2,\qquad
 \mu[b-\delta,b]\gtrsim \delta^{d/2}/\log^d(1/\delta).
\]
Under just the displayed little-oh assumption one has
\[
 |\arccos(2b_L-1)-\arccos(2b-1)|\lesssim\log L/L,\qquad
 \sup\int (1-v)^{-p}\,d\mu<\infty,\ p\ge d/2\ \Longrightarrow\ \sup b<1 .
\]
The last conclusion also follows with the integral restricted to \(v\ge 1/2\).

## Why it works

PROVED route. Exponential accuracy of \(\int(1+(s-1)v)^{-1}d\mu\) on \([1/2,3/2]\) suffices. The bounded analytic difference in the half-disks about 1 of radius 1/2 is exponentially small on radius 1/4 by harmonic measure. Cauchy costs \(4^j\) for moment j. The shifted Chebyshev recurrence costs at most \(20^j\) in this weighted coefficient norm. Reduce \(\alpha\) to absorb an extra fixed exponential in the degree.

Test with \(T_n(2v/a-1)^2\), \(n\asymp L\) small enough, \(a\ge b_0/2\). It is at most one below a and at least \(\frac14 e^{c'n\sqrt t}\) above \(a+t\). An atom past the other support forces \(t\lesssim(\log L/L)^2\). Compare L against the limit for overshoot. For undershoot compare **2L against L**, clipping both endpoints below at \(b_0/2\). Sum the errors at successive doublings and use \(b\le\liminf b_{2^jL}\). This avoids assuming limiting edge mass.

Set \(L=\lceil A\delta^{-1/2}\log(1/\delta)\rceil\). On the common interval ending at \(B=\min(1,b+\delta/4)\), the substitution \(v=B(1+\cos\theta)/2\) gives angular separation \(\gtrsim\sqrt\delta\) between \(v\le b-\delta\) and \(v\ge b-\delta/4\). Smooth the even indicator at the midway angle with a normalized Fejér kernel of order \(C/\sqrt\delta\) so both errors are below 1/4. Compose with the probability of a majority of \(C_d\log L\) independent successes, taking odd degree. Errors become \(O(L^{-d-1})\). The polynomial fits for large A, including exponential growth on extending from B to 1. Transfer the atom to get the mass bound.

CHECKED variant. With B fixed at 1, the same bounded cutoff separates angles \(K\log L/L\) apart. The same two comparisons and geometric sum give the angular bound. If b could approach 1, choose for each large L a member with edge angle at most \(\log L/L\). Its finite atom then lies within \(O(\log L/L)\) of angle zero. Transfer once more, cutting at twice this larger width. The limit has mass \(\gtrsim L^{-d}\) within \(O((\log L/L)^2)\) of 1, which for \(p>d/2\) contradicts the moment upper bound \(O((\log L/L)^{2p})\).

CHECKED borderline improvement by hand, beyond the paper. Even \(p=d/2\) suffices. Write \(\theta=\arccos(2v-1)\), and \(\theta_L,\theta_*\) for the finite and limiting edge angles. The moment assumption gives \(\int\theta^{-d}\,d\mu\le C\). A cutoff of width \(\log L/L\) loses too much here. The idea is to test **twice at the same center**, with the second polynomial pricing displacement.

Choose integers \(2k>d,\ 2m>4k+d\) and \(n=\lfloor\alpha L/(2m)\rfloor\). For \(0\le u\le\pi/3\) use the even trigonometric polynomials
\[
 F(z)=\left(\frac{\sin(nz/2)}{n\sin(z/2)}\right)^{2m},\quad
 K=F(\theta-u)+F(\theta+u),\quad
 Q=\left(\frac{L^2(\cos\theta-\cos u)}{1+Lu}\right)^{2k}K
\]
with removable values filled in. Both K and Q are polynomials in v of degree at most \(\alpha L\) for large L. With \(w=L|\theta-u|\), one has \(K\lesssim(1+w)^{-2m}\) on \([0,\pi]\), since the circular distance to \(-u\) is at least that to u. The factor inside the power in Q costs \(O(w+w^2)\). Thus both tests are uniformly bounded and \(\theta^d Q\lesssim L^{-d}(1+Lu)^d\).

Take \(u=\theta_{2L}\le\pi/3\). Transfer K from \(2L\) via \(\mu\) to L. The atom and \(K(u)\ge1\) give \(\int K\,d\mu_L\gtrsim L^{-d}\). Transfer Q from the limit to obtain \(\int Q\,d\mu_L\lesssim L^{-d}(1+Lu)^d\). If \(\Delta=\theta_L-u\ge1/L\), then throughout the support of \(\mu_L\)
\[
 \cos u-\cos\theta\gtrsim(\theta-u)(\theta+u)\ge\Delta(u+1/L).
\]
Consequently \(Q\gtrsim(L\Delta)^{2k}K\) there. Including the easier case of smaller \(\Delta\) gives
\[
 L\theta_L\le Lu+C(1+Lu)^{d/(2k)}.
\]

If the limiting edges approach 1, choose a member with \(\theta_*\le2^{-N}\) for arbitrarily large N. Put \(x_j=2^j\theta_{2^j}\). The angular bound gives \(x_j=O(j+1)\) for \(J\le j\le N\), with J fixed large enough for the centers to be admissible. The last inequality gives \(x_j\le3x_{j+1}/4+C'\) for \(j<N\), since \(d/(2k)<1\). Iterating back from N makes \(x_j\) uniformly bounded on \(J\le j\le N/2\). At each of those scales transfer K centered at \(\theta_{2^j}\) to the limit. Each \(2^{jd}\int K\,d\mu\) is bounded below by a fixed positive constant. Yet
\[
 \sum_{J\le j\le N/2} 2^{jd} K_{2^j,\theta_{2^j}}(\theta)
 \lesssim\sum_{j\in\mathbb Z} 2^{jd}(1+2^j\theta)^{-2m}\lesssim\theta^{-d}
\]
by splitting at \(2^j\theta=1\). Integration contradicts the uniform moment bound. This last summation needs a genuine inverse moment. A separate upper bound of order \(r^d\) for each angular interval \([0,r]\) does not pay for all scales.

## Limits

CHECKED sharpness for \(d=3\). Push \(2\sin^2\theta\,d\theta/(2\pi)\) on the circle to v and use the same weights on the L equally spaced points including zero, replacing \(d\theta/(2\pi)\) by \(1/L\). The trapezoid rule is exact for every polynomial of degree at most \(L-3\), since weighting adds at most two Fourier modes. The zero node has zero weight. The two nearest nodes give one extreme atom of weight \(\asymp L^{-3}\). The limiting edge is 1 and every inverse moment with \(p<3/2\) is finite. Thus even exact polynomial data leave the subcritical claim false.

A fixed number of moments cannot give the same conclusion. The algebraic-error variants are hand deductions here, without a Lean check. CITED mixing and real-field scaling estimates used for the Ising transform were not replayed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. Use \(v=e^{-\tau E}\) at a fixed physical time on spatial boxes, after removing the vacuum. Seek weights with a polynomial atom floor, a bounded total and a uniform inverse moment of order d/2. Reject the ordinary heat trace per spatial volume first. Products of independent excited modes make it grow exponentially in volume. A local field avoids that cost but can have zero overlap with the lightest state. See [the survey](../coverage/2026-12-26.md) for the precise test.
- Critical phenomena (2026-12-26) — ARGUED, untested for a four-dimensional Lee–Yang scaling edge. First check whether an atom of weight at least a constant times the inverse volume persists near the edge.

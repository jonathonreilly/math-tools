---
name: Linearizing an exponential of white noise on a short interval
does: Uses delayed convolution support and a singular kernel to force both signs locally for every real projection of a random vector of distributions.
use_when: A causal Laplace transform exponentiates independent noise and projections may mix derivatives of one component.
kind: local-to-global
field: Random distributions and analytic number theory
status: proved
checked: Codex checked the delay, zero-one argument, endpoint exponent and conditional small-ball constants by hand.
source: https://hexagonmath.org/pdf/2612.07558v1 Lemma 5.2 and Proposition 6.1 with Lemmas 6.2–6.3, pp. 13–17
found: 2026-12-28
---

## Statement

PROVED. Use finitely many independent white noises \(W_j\) on \((0,\infty)\) of Lebesgue intensity, real or circular complex \((W'_j+iW''_j)/\sqrt2\) with independent real parts before scaling. Let \(\theta_j\in\mathbb R,\ \theta_j\ge-1/2\). For \(\Re z>0\), with the power real on the positive axis, define a distribution \(V_j\) supported on \([0,\infty)\) by
\[
 \mathcal L V_j(z)=z^{\theta_j}
 \exp\!\int_0^\infty (e^{-zt}-e^{-t})\,dW_j(t)/\sqrt t.
\]
It is unique among distributions tempered after every positive exponential damping. For each \(j\) choose finitely many distinct nonnegative derivative orders, including 0 as in the paper. Form the real vector of these derivatives, splitting complex coordinates. Almost surely on every nonempty open subinterval of \((0,\infty)\) **every** nonzero real linear combination fails to be a locally finite signed measure. Each takes both strict signs on nonnegative smooth compactly supported tests in that interval.

## Why it works

PROVED. Gaussian moments and the disc mean-value inequality give almost sure polynomial growth on each \(\Re z\ge\eta>0\). Divide by a sufficiently large power of \(1+z\), invert on a vertical line, shift right to obtain causal support and differentiate back.

Fix rational \(b>0\). Let \(w_j\) use only \(0<t<b\) in the displayed integral, \(U_j=1_{t>b}dW_j(t)/\sqrt t\), \(Q_j=\mathcal L U_j\). Multiply \(V_j\) by \(e^{Q_j(1)}\) before conditioning. The same invertible multiplication acts on all its derivatives. On \((b,2b)\) the result is exactly
\[
 w_j+w_j*U_j.
\]
Indeed \(e^{2bz}(e^{Q_j}-1-Q_j)=(e^{bz}Q_j)^2\int_0^1(1-s)e^{sQ_j}\,ds\) has polynomial growth on the shifted half-planes, so the omitted terms start at \(2b\). Removing the future-dependent constant makes past tests measurable.

CHECKED. Local \(L^2\) regularity of \(w_j\) across 0 is a germ event. Cutting at successively smaller \(b\) changes the germ only by a nonzero scalar. If regularity held almost surely, weak convergence of \(\sqrt r e^{-rt}1_{t\ge0}\) to zero in \(L^2\) and exponential damping away from zero would give \(\sqrt r\,\mathcal Lw_j(r)\to0\). Its log modulus is a centered nondegenerate Gaussian plus \((\theta_j+1/2)\log r\), positive with probability at least \(1/2\) for \(r>1\). The zero-one law therefore excludes regularity. Factoring \(P\) and integrating each first-order equation shows \(P(\partial)w_j\) cannot be locally \(L^2\) either for any nonzero polynomial. This last implication is pathwise.

PROVED. In \((l,r)\subset(b,2b)\), choose a nonzero combination from information up to \(l\). Write a contributing component as \(u=P(\partial)w_j\) and mollify the combination by a smooth nonnegative unit mass \(\psi_\epsilon\) supported on \([-\epsilon,\epsilon]\). On a compact subinterval of length \(A>0\) at distance greater than \(\delta>0\) from the endpoints, fresh noise gives conditional variance at least
\[
 \sigma_\epsilon^2=(4b)^{-1}\int_{-\delta}^{\delta}|u*\psi_\epsilon|^2.
\]
This diverges by weak compactness. If the mollified \(L^1\) norm there is at most \(M\), at least half the interval has magnitude at most \(2M/A\). Integrate the one-point Gaussian density bound to obtain probability at most \(8M/(A\sqrt{2\pi}\sigma_\epsilon)\), without independence in the spatial variable. A measure would have bounded norms eventually along a dyadic sequence. Apply [successive dimension loss](surviving-directions.md), then countably many rational windows. A distribution positive on all nonnegative tests is a measure by domination with a cutoff, giving both signs.

## Limits

CITED precedent is the scalar threshold argument of Davidson, as credited at the start of §6. The proof below \(-1/2\) loses its contradiction. This is no necessity claim. A repeated derivative or perfectly correlated noise can give exact cancellation. I did not rebuild the stochastic inversion and measurable-version theory in Lean.

## Tried on

- **Yang–Mills, 2026-12-28. CHECKED · direct transfer fails.** A diagonal connected time correlation in a vacuum representation is a Laplace transform of positive spectral mass, hence nonnegative at positive time. Local sign oscillation of that correlation is impossible. For signed terms one would first need additive support under convolution and fresh conditionally Gaussian increments. Neither follows from reflection positivity.

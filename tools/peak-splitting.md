---
name: Variance convergence by splitting at a soft maximum
does: Obtain pressure curvature for a bounded-defect word statistic without a summable mixing rate.
use_when: Partition sums factor within constants, but the limiting variance might oscillate with length.
kind: multiscale
field: Ergodic theory
status: proved
checked: CHECKED by Codex on the normalized split, order of limits and conversion of quadratic expansion to a classical derivative.
source: https://hexagonmath.org/pdf/2612.08174v2 pp. 1–12, Theorem A, Proposition 6, (18)–(20)
found: 2026-12-26
---

## Statement

PROVED. On a finite alphabet suppose cylinder probabilities satisfy \(C^{-1}\mu[u]\mu[v]\le\mu[uv]\le C\mu[u]\mu[v]\) for all words. Discard zero letters. Let \(f(\varnothing)=0,\ |f(uv)-f(u)-f(v)|\le B\), and let \(f_n\) evaluate \(f\) on the first \(n\) symbols. Define \(K(\theta)=\lim n^{-1}\log E_\mu e^{\theta f_n}\). For each real tilt there is a unique stationary probability with \(p_\theta[w]\asymp_\theta\mu[w]e^{\theta f(w)-|w|K(\theta)}\) uniformly over words. Then
\[
 K''(\theta)=\lim_n n^{-1}\operatorname{Var}_{p_\theta}(f_n).
\]
At zero the same limit holds under \(\mu\). Either \(f(w)-a|w|\) is uniformly bounded for some \(a\), giving linear pressure, or the limit is bounded above and away from zero on compact tilt intervals.

## Why it works

Under a stationary tilt center the path \(S_i=f_i-iK'(\theta)\) and let \(\sigma_n^2\) be its variance. Record convolution gives order \(n\) variance in the unbounded case. Weight every split \(k\) of a word of length \(k+m\) by \(e^{tS_k}/\sum_i e^{tS_i}\), \(t>0\). CHECKED. The weights sum to one. If \(u,v\) are the reciprocals of the two exponential sums read away from the split, including the peak in both, the weight is \(uv/(u+v-uv)\) within factors \(e^{\pm tB}\).

The hard input is Proposition 6. Average half-path laws over lengths through \(n\) with the reciprocal weight and normalize by \(\sigma_n\). Survival tails give tight weighted measures. Removing the weight gives invariant infinite measures, fixed up to scale by ergodicity and normalized by telescoping the log of the exponential sum. Independent halves then give a finite positive constant \(D_t\) after dividing the triangular sum by \(\sigma_n^2\). Delete \(g\) letters near the peak to compare with independence by a **relative** factor. The ratio of limsup to liminf of \(n/\sigma_n^2\) is at most \(e^{O(t(g+1))}(1+\psi(g))/(1-\psi(g))\), where \(\psi\) is the worst relative mixing error. Send \(t\) to zero first, then \(g\) to infinity. The unknown \(D_t\) cancels.

At length \(kn\) the normal exponential moment limit leaves log cut error \(O(1)/k\) after division by \(k\). Let \(k\) grow to get the quadratic expansion. Convex secants of width \(\epsilon |h|\) at \(\theta+h\) bound the derivative error by \(K''(\theta)\epsilon |h|/2+o_\epsilon(|h|)\) with the variance as candidate coefficient.

## Limits

No continuity of the second derivative or rate is supplied. I did not independently establish the uniqueness of the infinite measures, the functional limit theorem or the projection applications.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, worthwhile only for a normalized interface law. Test the adjacent cylinder ratio for the same boundary label on two successive slabs. If it grows as the mesh shrinks, the constant in the deletion estimate is lost. The raw Wilson action pays per cut plaquette. Even uniform curvature would still need a signed relation to the torus defect.

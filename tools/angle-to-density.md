---
name: From a two-sided angle estimate to spectral regularity
does: Turn rare near-coincidences of decaying solution directions into Hölder bounds for the density-of-states distribution and Lyapunov exponent.
use_when: The two half-lines are dependent but a joint small-angle estimate survives.
kind: bound
field: Spectral theory
status: proved
checked: CHECKED by hand, sine tail integration, Poisson localization and logarithmic modulus
source: https://arxiv.org/pdf/2612.35773v1 Theorem 2 and §7, pp. 6 and 31–36
found: 2026-12-26
---

## Statement

PROVED ([Theorem 2](https://arxiv.org/pdf/2612.35773v1#page=6)). On \(\ell^2(\mathbb Z)\) let \(Hu(n)=u(n+1)+u(n-1)+v(T^n\omega)u(n)\) for an invertible ergodic probability transformation, real measurable \(v\), and \(\mathbb E\log(1+|v|)<\infty\). On an open energy set let the Lyapunov exponent \(L\) be positive. For solutions decaying respectively at the two ends let \(\theta_\pm\) denote the lines through \((u(0),u(-1))\). On every compact subinterval suppose for a.e. energy
\(\Pr\{d(\theta_+,\theta_-)<r\}\le Cr^\alpha,\ 0<r\le1\),
where \(d\in[0,\pi/2]\) is angular distance. Then \(L\) and the integrated density of states are locally Hölder. Inside the given interval use any \(0<s<\min(1,\alpha)\).

## Why it works

The Wronskian bounds the boundary diagonal resolvent by \(1/\sin d\). CHECKED enlarge \(C\) to at least one. Its expected \(s\)-power is bounded by \(1+sC(\pi/2)^\alpha/(\alpha-s)\). For any probability Stieltjes transform \(F(z)=\int(t-z)^{-1}d\sigma\), \(h=\Re(-iF)^s\) lies between \(\cos(\pi s/2)|F|^s\) and \(|F|^s\). CITED Hardy theory after Cayley transformation gives exact Poisson extension of \(h\) since a power \(q/s>1\) is integrable in Hardy norm for \(s<q<1\). At height \(y\le h_0\) and distance at least \(h_0\) from center the Poisson kernel is bounded by that at height \(h_0\), controlling the exterior by \(h_0^{-s}/\cos(\pi s/2)\).

CHECKED \(\sigma([x-r,x+r])\le(2r|F(x+ir)|)^s\). Average, then integrate the interval bound against \(h_1/[r(r+h_1)]\) to control the change of log potential by \(O(h_1^s)\). CITED Thouless formula identifies that potential with \(L\).

## Limits

I did not rederive boundary solution identification or the cited inputs. Separate regular marginals need not control the diagonal. Identical uniform angles give the extreme failure.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED failed as a direct gap test. A continuous density positive down to energy zero can obey every stated interval bound with exponent below one.

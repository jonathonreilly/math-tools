---
name: Exact early termination of a two-moment Hankel bound
does: Stop accumulating Gram lags as soon as the optimal two-moment tail certificate must vanish.
use_when: Many rank-residual screens are inconclusive and exact Gram construction dominates cost.
kind: computation-to-proof
field: Numerical linear algebra
status: proved
checked: CHECKED by Codex (squaring the threshold, constructing both extremizers and checking the sliding recurrence).
source: https://hexagonmath.org/2612.07488v1 §§3–5, moment theorem, partial diagonals and Algorithm 1
found: 2026-12-27
---

## Statement

PROVED. For $G=H^*H$ of order $L$, $1\le d<L$, $T=\operatorname{Tr}G,\ V=\operatorname{Tr}G^2$, the sum of all but the largest $d$ eigenvalues is at least
$$F_d=\left[T-\frac{dT+\sqrt{d(L-d)(LV-T^2)}}{L}\right]_+.$$
This is sharp over positive semidefinite matrices with those moments. For any partial sum $V'$ of squared moduli of entries, counting each position at most once, $dV'\ge T^2$ certifies $F_d=0$. At completion the test is necessary as well.

## Why it works

CITED centered trace bound. Subtract the mean from both the eigenvalue list and the indicator of the top $d$ entries before Cauchy–Schwarz. CHECKED. The difference after squaring the radical and $(L-d)T$ is $L(L-d)(dV-T^2)$. When the bound is positive take two constant levels $(T-F_d)/d,F_d/(L-d)$. Otherwise interpolate from equal weight on $d$ coordinates to weight on one.

For vector samples $z_0,\dots,z_{R+L-2}$, stack the $R$ consecutive samples starting at $i$ into column $i$. At lag $l$ slide a length-$R$ sum of $\langle z_t,z_{t+l}\rangle$, subtracting the outgoing term and adding the incoming one. Compute $T$ on lag zero, then add **twice** each positive lag's squared norm. Exact integers suffice after common scaling. For intervals use a lower bound on $V'$ and an upper bound on $T$.

## Limits

CHECKED. Spectra $(3,3,0)$ and $(4,1,1)$ agree on both moments yet have different rank-two tails. Positive semidefinite sharpness need not be Hankel sharpness. The fixed-width implementation, timings and fallback were not run.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, failed as a direct test. For $d=1$ the exit requires exact rank at most one. A positive allowance needs a different inequality. See [two boundary moments](slab-envelope.md) for a derived test retaining the unresolved spectrum.

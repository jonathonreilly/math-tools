---
name: Typical-count truncation before Fourier squaring
does: Biased subset redistribution gives Shannon-entropy decay times a phase average.
use_when: Squaring a random subset characteristic function overweights atypical subset sizes.
kind: bound
field: Analytic number theory
status: proved
checked: Normalized redistribution, radius and Parseval calculation by Codex (hand check)
source: https://hexagonmath.org/2612.05803v1 §7, equations (7.7)–(7.9), pp. 14–15
found: 2026-12-22
---

## Statement

PROVED, finite version. Fix $j\ge1$, real $t_l$, $0<\theta<1$, $v=1-\theta$, $h=-\theta\log\theta-v\log v$. Select each $l$ independently with probability $\theta$. Let $\nu^\circ$ be the subprobability law of the sum of selected $t_l$ restricted to counts $|q-\theta j|\le w$ for $w>0$. For $R=\sqrt{\theta/v}$,
$$|\widehat{\nu^\circ}(\xi)|^2\le(2w+1)e^{-jh+w|\log(\theta/v)|}
\int_0^{2\pi}\frac{|\prod_l(1+Re^{i\alpha-i\xi t_l})|^2}{(1+R^2)^j}\frac{d\alpha}{2\pi}.$$
Discarded mass is at most $j\theta v/w^2$.

## Why it works

CHECKED. Group the generating polynomial by degree. In Cauchy–Schwarz give coefficient $q$ weight $R^q/(1+R^2)^{j/2}$. Squared residual weight is $\theta^{2q}v^{2(j-q)}(1+R^2)^j/R^{2q}=\theta^qv^{j-q}$. Bound on the retained window and use Parseval. Chebyshev controls discarded mass.

PROVED use. For simple prime factors which can move between two boxes without changing a signed coefficient, replace a single allocation by all allocations weighted $\theta^q v^{j-q}$. A window with Lipschitz constant $D$ changes by at most $D\sum |t_l|$ per unit coefficient. Here the $t_l$ are prime logarithms.

## Limits

The angular integral can offset the exponential gain, for instance at zero frequency. The paper estimates it using arithmetic information. I did not check every local comparison or bilinear dispersion estimate.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Open only if a character expansion supplies interchangeable factors with the same signed amplitude. Swap one pair across the cut and compare the intertwiner contractions. If they differ at leading order, the free redistribution fails. No such family identified.
- Chowla cancellation for irreducible quadratic values (2026-12-22) — PROVED partial use. The comparable three-factor range remains outside the reduction.

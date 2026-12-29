---
name: Analytic spectral bands from binomial heat filters
does: Recover a holomorphic band mass and its first transfer moment without complexifying the spectral projection.
use_when: Real spectra have a common empty interval and integer-time heat correlations extend to the same complex neighborhood.
kind: decay-and-gaps
field: Constructive field theory
status: proved
checked: CHECKED coefficient norm, error exponent and holomorphic summation. Uniform complex Ising estimates and field limits not replayed.
source: https://github.com/tnflas/papers/blob/adfea5b6b7dfec4190cb72e5c10a71c411cf09be/Mathematics/Ising/35-High-Temperature-Ising-Mass-Curvature.pdf §3, pp. 13–15, especially (3.5)
found: 2026-12-28
---

## Statement

PROVED (scalar form). For real parameters in an open box let $k_j=\int_0^1 s^j\,d\nu(s)$ for finite positive measures of uniformly bounded mass, all supported outside $(a-\eta,a+\eta)$, $0<\eta<\min(a,1-a)$. Suppose all $k_j$, $j\ge0$, extend holomorphically to a common complex neighborhood with a bound independent of $j$. Then $\int_{s>a}d\nu$ and $\int_{s>a}s\,d\nu$ extend holomorphically near any interior real point. Where the band is a single atom of positive mass, the quotient gives its location. Uniform input bounds work for a family, and locally uniform convergence of each input moment transfers to both outputs.

## Why it works

CHECKED. Expand $Q_N(s)=\sum_{j\ge\lceil Na\rceil}\binom Nj s^j(1-s)^{N-j}$ through $j=N$. The coefficient absolute sum is at most $3^N$. On the real support the step error is at most $2e^{-2\eta^2N}$ by the binomial tail bound (CITED). Replace powers by $k_j$ or $k_{j+1}$. Successive differences cost $O(3^N)$ in the complex domain but decay geometrically on the real box. Apply the two-constants theorem on a disk slit along an interior real interval separately in each coordinate. On a small neighborhood of its interior the harmonic weight of the slit approaches one. Choose the product $\theta$ of weights with $2\eta^2\theta>(1-\theta)\log3$, giving a summable geometric series.

## Limits

ARGUED. A closing band interval destroys uniformity. Small errors in high moments are multiplied exponentially. A single atom is an extra hypothesis for the quotient interpretation.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Untested secondary tool. After a common interval is proved, track a candidate level in a complex coupling disk. A shrinking disk or a second unresolved level kills the application. It cannot provide the first gap.

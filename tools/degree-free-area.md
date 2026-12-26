---
name: A logarithmic area bound uniform over mixture degrees
does: Convert a pointwise budget on a mixture of dilates into a lower bound on the available range of scales.
use_when: Different degrees or rates sample the same discrepancy and an opposing term comes from a decreasing profile.
kind: bound
field: Information theory
status: proved
checked: CHECKED by hand the finite-window inequality below, including the two lost tails and shift correction. Did not verify all channel estimates needed to make the losses small.
source: https://arxiv.org/pdf/2612.39978 §6, pp. 22–24, lower bound in Theorem 5
found: 2026-12-26
---

## Statement

PROVED in the channel setting. CHECKED general form of the integration step. Let $0<a<b$, $N>0$ random, $g\ge0$ measurable with $I=\int_0^\infty g(s)\,ds/s<\infty$. Let $h_j\ge0$ sum to one, $d_j\ge1$ with finite weighted log mean, and $f$ decrease from $J<\infty$ to zero, locally absolutely continuous with $0\le -s f'(s)\le K$. If for $a\le t\le b$
$$\mathbb E g(tN)\le \delta+\sum_j h_j[f(t/(d_j+t))-f(t)],$$
then
$$I\le\delta\log(b/a)+J\sum_j h_j\log d_j+K(b-a)+
\mathbb E\left[\int_0^{aN}g(s)\frac{ds}{s}+\int_{bN}^\infty g(s)\frac{ds}{s}\right].$$
In particular, a fixed positive surplus after losses forces exponential scale range in $1/\delta$ for $\delta>0$. Multipliers on the correction can be absorbed into $f$.

## Why it works

CHECKED. Integrate against $dt/t$ before estimating degrees. Every rescaled full area is $I$. For a pure shift $t/d$ the full area of the difference is $J\log d$ by writing the drop as a positive measure, each drop at $s$ counted on $[s,d\cdot s]$. The additional shift costs at most $K\log(1+t/d)\le Kt$. Tonelli and truncation give the formula.

PROVED application on p. 24. Independent Poisson observations at a variable of degree $i$ pool to time $it$. Compare conditional entropy with the equal-capacity erasure curve. The first Poisson point controls the check correction. The window is $[\Delta/\bar d_c,1]$ for capacity slack $\Delta$ and mean check degree $\bar d_c$. Control of both tails is essential to the exponent.

## Limits

A distribution concentrated far outside the window can lose the entire area. For $g(s)\le\min(ps,e^{-s/2})$ the losses are at most $pa\mathbb E N$ and $\mathbb E[2e^{-bN/2}/(bN)]$. An unrestricted sign change invalidates the positive-area argument.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, open as a diagnostic. Use $g(s)=e^{-s}-e^{-2s}$ on positive transfer energies. CHECKED its full log area is $\log2$ per mode by integration over rates from one to two. Thus integrating every mode with unit weight counts multiplicities even for arbitrarily heavy modes. Kill a proposed application if it needs the full unweighted trace or loses the infrared end. A physical-time damping and a separate Wilson-specific control of the missing low energies would be required. This alone also holds for a photon.

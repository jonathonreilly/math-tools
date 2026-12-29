---
name: Quadratic damping of surviving frequency patterns
does: Normalize positive trigonometric blocks by charging each possible resonance to its participating sites.
use_when: A product has useful typical growth but its factors have a few short frequency relations.
kind: bound
field: Harmonic analysis
status: proved
checked: CHECKED by Codex — the pattern inequality, block removal and error margins by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/Arithmetic-classification-and-non-Pisot-singularity-for-Bernoulli-convolutions-October-3-2026/paper.pdf §6, Damping the possible frequency cancellations and Bounded integral
found: 2026-12-27
---

## Statement

PROVED for the specific factors below. CHECKED abstraction of the proof. On a finite positive measure space use a finite ordered list of finite blocks. For each site $i$ let $|Z_i|=1$, $x_i=|G_i|\le x_*<1/2$ with $x_*>0$. In a block $B$ retain a list $\mathcal A_B\subset\{-1,0,1\}^B$ containing zero. Nonzero retained patterns have support size $o(d)\ge2$. Put
$$\eta_i=\sum_{d\in\mathcal A_B:\ d_i\ne0}\frac{x_*^{o(d)-2}}{o(d)},\quad h_i=1-\eta_i x_i^2>0,\quad
 F_i=h_i[1+(1-x_i^2)(Z_iG_i+\overline{Z_iG_i})].$$
When expanding the bracket at each site as constant, positive or conjugate term, require each omitted pattern to have zero integral **including** all $h_i$ in its block and all earlier complete factors, with later blocks removed. Then $\int\prod_i F_i\le\int1$.

## Why it works

CHECKED. Strip the last block first. With $S=\operatorname{supp}d$, $k=|S|\ge2$,
$$\prod_{i\in S}x_i\le(\sum_{i\in S}x_i^2/k)^{k/2}\le x_*^{k-2}\sum_{i\in S}x_i^2/k.$$
Thus retained terms cost at most $1+\sum_i\eta_i x_i^2$. The common product of $h_i$ pays this by $1-t\le e^{-t}$. Earlier factors are nonnegative, so repeat. The bound uses no independence.

PROVED example. With $\beta\in(1.8392,1.8393)$ and $\beta^3-\beta^2-\beta-1=\beta^{-30}$, take 21 fast frequencies proportional to $\beta^i$ per block, skipping one index. Slow predictor frequencies in $G_i$ are at most $\beta^{i-30}$ in those units. The reference has Fourier support in $[-1,1]$ and the first fast frequency exceeds 10. Read high digits first by $v\gets\beta v+d$. From zero allow a zero or an excursion
$$\sigma,-\sigma,-\sigma,(0,-\sigma,-\sigma)^\ell,-\sigma,\qquad \sigma=\pm1,\ \ell\ge0,$$
allowing omission of the last digit only at block end. These excursions use the near-cubic relation. Propagated error is below $.005$ and all slow terms below $.025$ in units at the failure. A forbidden step has magnitude above $1.5$ against remaining fast cost below $1.192$. Wrong terminal states leave at least $\beta-1-.005$ against $.649$. Either remainder exceeds $.1$ after slow costs. At $x_*=.199$, counting excursions gives total nonzero pattern weight below $.081$.

## Limits

A single surviving digit can cause linear cost. Positivity and the common damping factors matter. A useful asymptotic saving still needs positive mean log gain after damping. CHECKED. An [integer audit](../work/degree31.py) of Appendix A reproduced its root inequalities and finite predictor results. Counting paths of length 21 by state and number of nonzero digits gives a nonzero weight below $.076686458$ at $x_*=.199$. With the paper's moment bounds the mean log gain exceeds $.000222$, versus extra volume rate below $.0002094$. The analytic error estimates and limiting argument are outside this computation.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · Open for blocked products. Expand small centered gauge factors on a block, integrate over shared links, and keep only patterns admitting a singlet, with the earlier density included. Reject the proposal if earlier factors revive a singleton or if the sum of charges scales like the microscopic volume. CHECKED. The [one-link calculation](../work/transfer.md) gives the sharp six-factor Haar charges. Direct Wilson reweighting fails in both groups. Even absolute errors after deterministic centering have an extensive lower bound. The signed comparison in §3 remains open.
- Singular Bernoulli convolutions beyond Pisot parameters (2026-12-27) · PROVED use in §6, subject to its certificate. The gain must exceed the logarithmic volume growth of the extra expanding conjugates.

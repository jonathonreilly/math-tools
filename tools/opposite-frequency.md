---
name: One-sided spectral tails for a bosonic pairing cost
does: Turn decay on one frequency half-line into a minimum energy cost linear in observation time.
use_when: An anomalous covariance samples a thin strip about opposite frequencies and particle number is expensive to control.
kind: bound
field: Quantum field theory
status: proved
checked: CHECKED by Codex (deriving the weighted trace split and the translated envelope bound).
source: https://hexagonmath.org/2612.07464v1 §§9–13, weighted pair bound and Schur lemma
found: 2026-12-27
---

## Statement

PROVED (kernel step). In a conjugation-compatible mode space $L^2(dq)$ take positive multiplication $H$, real frequency $\nu$, vector coefficient $V$, $a=|V|/\sqrt H$, and symmetric $B(q,q')=V(q)\cdot V(q')f(T(\nu(q)+\nu(q')))$ with bilinear dot product, $f$ Schwartz, $T\ge1$. Suppose the pushforwards by $\nu$ of $|V|^2dq,a^2dq,a\,dq$ have densities, and $a(q)\le a_*(\nu(q))$. Bound each density and $a_*$ by $C(1+x_+)^m e^{-c x_-}$, $x_\pm=\max(\pm x,0)$, $c>0,m\ge0$.

For $\gamma\ge0$ and $\left(\begin{smallmatrix}1+\gamma&\alpha\\\alpha^*&\bar\gamma\end{smallmatrix}\right)\ge0$ with $E=\operatorname{Tr}H\gamma<\infty$,
$$
|\operatorname{Tr} B\alpha|^2\le E\big(\|BH^{-1/2}\|_{HS}^2+E\|H^{-1/2}BH^{-1/2}\|^2\big)
\le E(C_1/T+C_2 E/T^2).
$$
Read on bounded cutoffs respecting the mode variables with bounded covariance, or for convergent cutoff pairings with these uniform hypotheses. Adding a nonnegative number term, a fixed negative target $-\eta<0$ requires $C_1 E/T+C_2(E/T)^2\ge\eta^2$.

## Why it works

CHECKED. Block positivity gives $\alpha=(1+\gamma)^{1/2}K\bar\gamma^{1/2}$ with $K$ contractive. Peel off $H^{1/2}\bar\gamma^{1/2}$ in trace Cauchy–Schwarz. Squaring the remaining Hilbert–Schmidt norm splits $1+\gamma$ into vacuum and occupied terms. Symmetry moves the single weight. For the double weight, put $u=T(x+y)$. When $|x|>2(1+|u/T|)$, one factor decays exponentially in $|x|$. Inside, both cost only powers of $1+|u|$. This gives the row and column estimate $O(T^{-1})$. Integrating also in $x$ costs one more polynomial power and gives the same rate for the **squared** single-weight norm.

## Limits

Dropping the negative-frequency decay can leave an infinite strip integral. Constants depend on the envelopes and sampler. The circular Bessel estimates, distributional limit and companion strict-target input were not independently verified.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no direct use. A signed-frequency pair model would need a uniform one-sided envelope and a covariance block with the physical energy weight. An even unbounded spectral density fails the envelope test.

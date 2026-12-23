---
name: Removing a common bath before comparing free energies
does: Bound a difference of log partition ratios by local mean costs and a tilted exponential moment.
use_when: Two constrained ensembles share a bath and their only cross term is a positive square.
kind: comparison
field: Statistical mechanics
status: proved
checked: Codex checked the two Jensen inequalities, sign upon subtraction and the centering requirement.
source: Hexagon 2612.05924v1 [Theorem 3.1(c), (9)–(11) and Remark 3.2, pp. 5–6](https://hexagonmath.org/pdf/2612.05924v1#page=5)
found: 2026-12-22
---

## Statement

PROVED in a path-integral model. CHECKED probability version. At settings $j=0,1$ let $A_j$ be random vectors in a real or complex Hilbert space with finite second moments, independent of a common bath vector $B$. Take $\beta>0$. Define $d\tilde P(B)\propto e^{-\|B\|^2}dP(B)$ and assume $\tilde{\mathbb E}B=0$ and
$$\tilde{\mathbb E}e^{-2\Re\langle a,B\rangle}\le e^{2C\|a\|^2}$$
for all relevant $a$, $C\ge0$. Put $m_j=\beta^{-1}\mathbb E\|A_j\|^2$ and $l_j=\beta^{-1}\log\mathbb E e^{(2C-1)_+\|A_j\|^2}<\infty$. If $F_j=-\beta^{-1}\log\mathbb E e^{-\|A_j+B\|^2}$ then
$$-m_0-l_1\le F_1-F_0\le m_1+l_0.$$
In particular $l_j=0$ if $2C\le1$.

## Why it works

CHECKED. Divide the partition factor by $\mathbb E e^{-\|B\|^2}$. The ratio is the expectation of $e^{-\|A_j\|^2}$ times the inner tilted moment evaluated at $A_j$. Centering makes the inner factor at least one by Jensen. A second Jensen bound gives the lower ratio $e^{-\beta m_j}$. The assumed upper bound gives at most $e^{\beta l_j}$. Subtract the two free-energy intervals. In the source the zero Fourier mode cancels when the oscillator square is integrated. Time translation then centers each remaining bath mode even for asymmetric matter.

## Limits

The exponential-moment hypothesis is additional when $2C>1$. The bare bath and local variables must factor before adding the square. A fixed nonzero bath vector produces a linear term, showing why centering matters. Direct solvent interactions in Remark 3.2 are tested numerically. I did not check simulations.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, untested. For a change of gluing across periodic cuts seek a common conditioned complement, then test whether the difference can be represented by the stated positive squares. Kill the proposal if conditioning changes the bath normalization between gluings or if a number of order-one costs proportional to the cut area survives. No such Wilson factorization was established.

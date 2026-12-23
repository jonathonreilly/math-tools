---
name: Exchange sign under a shared Gaussian tilt
does: Bound a signed quenched log moment using an auxiliary field correlation.
use_when: Two samples have the same prior and separately normalized Gaussian tilts.
kind: bound
field: Probability
status: proved
checked: Scan author checked opposite Wilson pins. Paper reports a Lean replay for its own claim
source: Hexagon 2612.04728v1 [Chan Tin Ping, Lemma 1, §§3.1–3.3](https://hexagonmath.org/pdf/2612.04728v1#page=6) [2026-12-20 L234–254](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L234-L254)
found: 2026-12-20
---

## Statement

For any probability measure on a Euclidean unit ball, draw $u,v$ independently from its tilt by $e^{\lambda X\cdot u}$ given standard Gaussian $X$. With $\lambda>0,a\ge0$, $E_X\log\langle e^{-a u\cdot v}\rangle\le12a^2/\lambda$.

## Why it works

Give the fields correlation $r$ and call the functional $F$. Under two copies of the extra overlap tilt, exchanging partners reverses $\Delta=(u-u')\cdot(v-v')$ and favors its negative sign. Thus $F_r=\lambda^2 E\langle\Delta\rangle/2\le0$. Shifting the residual noise gives $F_{aa}\le-4F_r/\lambda^2+16\sqrt e/(3\lambda)$ for $r\in[0,1/2],a\le\lambda/2$. Average in $r$ and integrate twice, using $F_a(0,r)\le0$ and $F\le a$ for larger $a$.

## Limits

The estimate is signed. Reweighting the Gaussian field by partition functions or using different priors changes the experiment.

## Tried on

- Yang–Mills mass gap (2026-12-20): Failed uniformly under Wilson pins. With exponent $b(5x\cdot e-5y\cdot e+x\cdot y)$ the unique maximizer is $(e,-e)$, so the log moment tends to $a$ while $12a^2/\sqrt b$ vanishes.

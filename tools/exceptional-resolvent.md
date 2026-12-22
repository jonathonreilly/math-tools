---
name: Common exceptional set and diagonal resolvent sum rule
does: Pay for exceptional spectral peaks by counting sites uniformly in the energy parameter.
use_when: Local propagation confines the diagonal tail to a set chosen before integrating energy.
kind: bound
field: Spectral theory
status: conditional
checked: none
source: Hexagon 2612.05938v1 [Silas Hokanson, §12, Lemma 12.1 and (85)](https://hexagonmath.org/pdf/2612.05938v1#page=63) [project's actual statement](https://github.com/shok-ing/anderson-3d-lean/blob/94f1e30da53f2666f80596a6bbfefcaeaba2068c/spectrum/README.md#L1-L20) [2026-12-22 L194–203](../reports/arxiv-scan-2026-12-22-astra63.md#L194-L203)
found: 2026-12-22
---

## Statement

For a finite Hermitian $H$, $R=(H-E-it)^{-1}$, $t>0$, $q_x=\Im R_{xx}=t\|R\delta_x\|^2$, suppose $\sum_{q_x>K^n}q_x\le C\sum_{x\in B}q_x$ throughout an energy interval and $B$ is contained in an energy-independent set $B_0$. Then the integrated tail is at most $\pi C|B_0|$, pathwise even for random $H,B_0$.

## Why it works

Each spectral atom integrates to $\pi$ times its weight. The source propagates control by a local difference equation. In inverting $I_B+itR_{BB}$ each singular direction below $1/2$ consumes at least $1/4$ of $\|tR_{BB}\|_{\rm HS}^2$, so even a crude inverse price can use a rank bound.

## Limits

The tail comparison is a separate input. An atom at continuously random energy is missed almost surely at any fixed location while its random location carries full spectral mass.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. In a separator Gram solve require one exceptional set or a dominating spectral weight across parameters. No Wilson propagation estimate was provided.

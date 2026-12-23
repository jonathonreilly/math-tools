---
name: Common logarithmic offset for favorable scales
does: Select many usable geometric scales from an integrated boundary influence bound.
use_when: A field average is accessible while individual scales can have spikes.
kind: multiscale
field: Statistical mechanics
status: proved
checked: none
source: Hexagon 2612.05710v1 [Pei, Theorem 1.1 and §§3–4](https://hexagonmath.org/pdf/2612.05710v1#page=4) [2026-12-22 L454–463](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L454-L463) [2026-12-22 L510](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L510)
found: 2026-12-22
---

## Statement

For nonnegative measurable $m(L;h)$ with $\int_\mathbb R m(L;h)\,dh\le C/L$ for integers $L\ge1$ and fixed $b>0$, for almost every $h$ there is an unbounded sequence $N$ and offsets $u_N\in[0,b)$ on which $N^{-1}\sum_{j=0}^{N-1} e^{u_N+jb}m(\lfloor e^{u_N+jb}\rfloor;h)$ stays bounded. Hence the fraction exceeding threshold $A$ is at most that bound divided by $A$.

## Why it works

Average offsets uniformly. Integration in $h$ costs at most $2C$ independently of $N$. Fatou yields a finite lower limit almost everywhere. Choose one offset per good window. In planar finite-range ferromagnetic random-field Ising, pressure differentiation sums nonnegative pin influences while the total integrated cost is perimeter order.

## Limits

Exponential decay in the source also needs planar crossing geometry and monotone pins. A spike of width $1/L$ and height one at zero satisfies the integral bound.

## Tried on

- Yang–Mills mass gap (2026-12-22): Failed as a pointwise inference at prescribed coupling. The separate [window lemma](favorable-windows.md) keeps the physical parameter fixed and changes the frequency required of the scale estimates.

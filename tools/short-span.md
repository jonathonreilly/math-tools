---
name: Chebyshev loss on a single Krylov space
does: Bound the mean of a specific predictor from redraw losses on its first few iterates.
use_when: Uniform mixing is excessive and a degree-limited local span remains tractable.
kind: decay-and-gaps
field: Spectral theory
status: proved
checked: Scan author checked the compressed-degree identity and a varying-mesh binary example
source: [C222, §2](https://github.com/nihilist-narwhal/yang-mills/blob/c0d05edffe0ab46c50701396e068e312d6e00c9f/codex/research/222-axes.md) [C224, final paragraph](https://github.com/nihilist-narwhal/yang-mills/blob/c0d05edffe0ab46c50701396e068e312d6e00c9f/codex/research/224-bridge.md) [2026-12-21 L70–120](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L70-L120) [2026-12-21 L153–180](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L153-L180)
found: 2026-12-21
---

## Statement

Let $0\le M\le I$ be self-adjoint with $M1=1$ on a probability space, $Ef=Ef^2=V>0$, $c_i=\langle f,M^if\rangle$. If $[c_{a+b}-c_{a+b+1}]\succeq\gamma[c_{a+b}]$ for $0\le a,b\le j$, $j\ge1$, $0<\gamma<1$, then $V\le\operatorname{sech}^2(2j\operatorname{artanh}\sqrt\gamma)$.

## Why it works

Compress to the span through $M^jf$. Powers on $f$ are unchanged through degree $j$ and the compression lies in $[0,1-\gamma]$. Apply $T_j(2x/(1-\gamma)-1)$ normalized at one. The mean remains $V$ while the squared norm is bounded by $V$ times the stated factor.

## Limits

Use uncentered norms. A global refresh puts a constant in the span and fails even at small $V$. Test $c_{2j}-c_{2j+1}\ge\gamma c_{2j}$ first.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open for [pairing](pairing-projection.md) with a uniform direction and tail parity class among 64 in both histories, $j<D/4$. Require the bound at most $1-e^{-0.01}$. For a binary ring with $q=e^{-m/D}$ and parity updates the lower gap estimate is $((1-q^b)/(1+q^b))^4(1-q)^2/[2(1+q^2)]$, $b=D/2-2(j+1)>0$. At $j=\lfloor D/8\rfloor$ it passes for large fixed $m$. Bilinear closure fails for nonlinear staples.

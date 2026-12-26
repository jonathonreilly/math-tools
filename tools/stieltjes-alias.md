---
name: Counting atoms with an uncalibrated Stieltjes offset
does: Separate K positive lines from fewer lines at the optimal noise scale and construct exact aliases below the sample threshold.
use_when: A common unknown baseline contaminates resolvent samples and pole spacing can shrink.
kind: counterexample
field: Inverse problems
status: proved
checked: Codex checked the divided difference and the projected Jacobian by hand
source: https://hexagonmath.org/2612.08373v1 Theorem 1 and §§2–4, pp. 1–3
found: 2026-12-26
---

## Statement

PROVED. Fix $K=n+1\ge2$, $0<a<B$, $W>Kw_*>0$ and a nondegenerate compact interval of offsets. Observe $b+\int(t+x)^{-1}d\mu(x)$ at a fixed set of distinct positive $t$. Both competitors have positive mass $W$ in total, supported on $[a,B]$, each with its own constant offset. One has $K$ atoms with weights $\ge w_*$ and spacings $\ge h$. The other has at most $n$ atoms. As $h\downarrow0$, the infimum sup-norm distance of their observations is $\asymp h^{2n}$ for at least $2n+1$ samples and is exactly zero for fewer. Deterministic closed error balls separate precisely below half that distance.

## Why it works

PROVED. Multiply the difference by the monic product $D$ of $2n+1$ pole factors, padding repeats. Equal mass gives $\beta D+N$, $\deg N\le2n-1$. CHECKED. The divided difference of order $2n$ kills $N$ and sends $D$ to the sum of tags plus the sum of padded pole locations, uniformly positive. Interpolate $N$ and expand at infinity to control moments through $2n$. Squaring the monic polynomial vanishing on the rival gives target integral at least $w_*(n!h^n/2^n)^2$ by Lagrange interpolation on target nodes.

PROVED. Compress an equal-weight unit grid and its positive $n$-point Gaussian quadrature by $x=m+hu$ at an interior $m$. Matching through $2n-1$ gives the upper bound. For $2n$ tags change scaled moment differences $j=1,\ldots,2n-1$ to $h^{2n-j}\xi_j$. The quadrature parameters give local coordinates since a dual null polynomial minus a constant would have $n$ double zeros. Subtract one reading and divide by $h^{2n}$ before taking $h=0$. CHECKED. The Jacobian evaluates powers $s^2,\ldots,s^{2n}$ modulo constants at $s=(m+t)^{-1}$. A nonzero kernel would need a multiple of $\prod(s-s_i)$ with zero linear coefficient, impossible by positivity. The analytic implicit function theorem thus keeps all weights positive while an interior offset absorbs the common discrepancy.

## Limits

Constants depend on the tags and fixed class. This detects order, without recovering weights. The independent check did not cover the paper's calibration or parameter risk theorems.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a gap test. An arbitrarily weak extra low-energy line violates the weight floor while changing every fixed positive resolvent sample arbitrarily little. Even exact line counts of one observable would leave orthogonal states unseen.

---
name: Fixed-subgroup autocorrelation sieve
does: Project exact quotient correlations to a much smaller system of residue equations by a prime-order symmetry.
use_when: A difference-set multiplier has a large orbit space but a small fixed subgroup.
kind: computation-to-proof
field: Design theory
status: proved
checked: CHECKED by hand the fixed-shift orbit cancellation and zero-shift term. No archive replay.
source: https://hexagonmath.org/2612.09455v1 §§2.5–2.6, p. 4, Test X
found: 2026-12-29
---

## Statement

PROVED. Let \(D\subset\mathbb Z/v\) have size \(k\) and exactly \(\lambda\) ordered differences for every nonzero residue. Write \(n=k-\lambda\). For \(w\mid v,\ w>1\), let \(B(x)\) count elements of a translate in the fiber over \(x\bmod w\). Suppose \(B(ax)=B(x)\) for a unit \(a\) and \(t=a^e\) has prime order \(p\) modulo \(w\). For \(F=\ker(t-1)\) in \(\mathbb Z/w\), there must exist residues \(b_x\) constant on \(a\)-orbits of \(F\), each represented by an integer in \([0,v/w]\), satisfying modulo \(p\)
\[
 \sum_{x\in F} b_x=k,\qquad \sum_{x\in F} b_x b_{x+y}=\lambda v/w+n{\bf1}_{y=0}\quad(y\in F).
\]
Infeasibility rules out such a design with that multiplier.

## Why it works

CHECKED. In the full quotient a nonzero shift lifts to \(v/w\) nonzero differences. Zero lifts to one diagonal contribution \(k\) and \(v/w-1\) ordinary terms. Since \(ty=y\), the product \(B(x)B(x+y)\) is unchanged along a \(t\)-orbit. Every nonfixed orbit has size \(p\), so its contribution disappears, including in the mass equation. Search only the remaining orbit residues.

## Limits

The existence of the invariant translate needs its own multiplier theorem or verification. A shift outside F does not give this equation. Feasibility, timeouts and missing source data cannot certify existence or exclusion.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Wilson weights are real and a residue cancellation gives no inequality for their magnitudes.
- Circulant Hadamard conjecture (2026-12-29) — ARGUED, try the corresponding cyclic difference-set parameters when an admissible multiplier has a small fixed subgroup.

---
name: Half-precision blocks for the p-adic gamma function
does: Turns a table of square-root length into all gamma values modulo an odd prime power.
use_when: A trace formula repeatedly requests Morita gamma values at unrelated residues.
kind: computation-to-proof
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex — reconstructed the complete and partial block products including the zero residue.
source: https://hexagonmath.org/2612.09642v1 §5, exact trace recovery
found: 2026-12-28
---

## Statement

PROVED. For an odd prime $p$, integer $e\ge1$, let $N=p^e$, $B=p^{\lceil e/2\rceil}$. For integers $0\le j<B$, $b\ge0$, use $\Gamma_p(0)=1$ and $\Gamma_p(n)=(-1)^n\prod_{0<i<n,\,p\nmid i}i$ for positive $n$. With $S_j=\sum_{0<i<j,\,p\nmid i}i^{-1}$ modulo $N$,
$$\Gamma_p(j+bB)\equiv\Gamma_p(j)\{1+b[\Gamma_p(B)-1+B S_j]\}\pmod N.$$
Store the gamma and inverse-sum prefixes and the final full product. Use the residue modulo $N$ for a $p$-adic argument.

## Why it works

CHECKED. The units modulo $B$ pair with inverses leaving $1,-1$, so the signed full product is 1 modulo $B$. Translating a block by $hB$ multiplies its product by $1+hB\sum i^{-1}$ modulo $N$, as $N\mid B^2$. In a full block the sum vanishes modulo $B$ by negation. Thus $b$ blocks contribute $(1+(\Gamma_p(B)-1))^b$ with only the linear correction surviving, including for $j=0$. A final partial block supplies $bBS_j$. The same full-block argument with length $N$ gives periodicity on integers and continuity gives the extension.

## Limits

Requires odd $p$ and unit denominators. Work and storage for precomputation are $O(B)$ modular operations and words if inverses are available. For an integer trace bounded by $21q$ the centered lift needs $N>42q$ and denominators with valuation must first be accounted for. CITED in the paper are Gross–Koblitz and the Tate inputs. The finite K3 trace tables were not replayed.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen for the real Wilson pressure. Its integrals have no identified bounded integer lift.

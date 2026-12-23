---
name: Exact shared-shift rounding for modular differences
does: Count conversion errors exactly even for noncoprime moduli and correlated coordinates.
use_when: Several integer differences must be rounded consistently using a single fresh random translation.
kind: bound
field: Randomized rounding in distributed computation
status: proved
checked: Codex checked both signs of the defect, noncoprime residue counting and the union bound. No security assessment.
source: https://hexagonmath.org/2612.05777v1 §4 rounding lemma and §7 outer product packing
found: 2026-12-22
---

## Statement

PROVED. Let $q\ge1,M\ge2$ be integers, $[x]_q$ the least nonnegative residue, $\alpha$ uniform modulo $q$ independent of integer data $S,R,k$, and $D\equiv S-R\pmod q$. Write $f_\alpha(s)=\lfloor M[s+\alpha]_q/q\rfloor$, $e=MD-qk$. If $|e|<q$,
$$\Pr\{f_\alpha(S)-f_\alpha(R)\not\equiv k\bmod M\}=|e|/q.$$
In general the probability is at most $\min(1,|e|/q)$. This is conditional on fixed data. With a common shift for many coordinates the probability of any error is at most $\min(1,\sum_i |e_i|/q)$.

## Why it works

Modulo $M$ remove the inner reductions, subtract $k$, and obtain $\lfloor(a+e)/q\rfloor$ with $a=[M(R+\alpha)]_q$. For $c=\gcd(M,q)$, $a$ is uniform on multiples of $c$ below $q$ and $c\mid e$. The upper wrap interval for $e\ge0$ and lower interval for $e<0$ each have exactly $|e|/c$ bad residues when $|e|<q$. The wrap is $\pm1$, nonzero modulo $M$. In the source the same rounding follows packing. Place one block at powers $a<w_x$ and the other at powers $w_xb$, $b<w_y$, with $w_xw_y=N$. Each product has a different exponent below $N$, with no wrap.

## Limits

Independence between errors is unnecessary. Independence of the shift from the raw data is essential. Equality need not hold for large defects because multiple wraps can cancel modulo $M$. The protocol's error recursion and conditional security claims were not verified.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Rounding a growing number of local observables by this union bound can incur an extensive loss.

---
name: Joining residue cylinders at a shared record
does: Count admissible adjacent excursions by one progression and construct arbitrarily long misleading finite chains.
use_when: Local path restrictions are affine along residue words and may be mistaken for a global orbit obstruction.
kind: counterexample
field: Arithmetic dynamics
status: proved
checked: Codex derived the step sizes, collision test, limiting prefix bounds and divisibility obstruction by hand. The census and supplied Lean helpers were not replayed.
source: https://doi.org/10.5281/zenodo.25643790 §§2–5, pp. 1–3
found: 2026-12-28
---

## Statement

**PROVED.** Let $T(mq+r)=a_r q+b_r$ preserve positive integers with integral coefficients, $m\ge2$, $0\le r<m$, $a_r>0$. Encode a word $w$ of input residues, ignoring positivity momentarily, by its possible (start,end) pairs $(s_w+M_w t,e_w+E_w t)$ for integral $t$, or the empty set. For nonempty cylinders $u,v$ the centers of their joins exist precisely if $\gcd(E_u,M_v)\mid s_v-e_u$. They form one class modulo $\operatorname{lcm}(E_u,M_v)$. Finite positive state windows, interval constraints on endpoint gaps, strict interior heights above the next endpoint and pairwise distinct states are decided by clipping one integer interval and subtracting finitely many points.

For the shortcut map $x/2$ on evens and $(3x+1)/2$ on odds, any $\epsilon>0$, integer $K\ge1$ and start threshold admit arbitrarily large starts with $K$ successive finite bridges of the same positive length. All visited positions are distinct. In each bridge from $x$ to $y$, $0<y-x<\epsilon x$, interior states exceed $y$ and the peak is below $4x$.

## Why it works

**CHECKED.** Start with $(t,t)$. For the next letter solve $e+Et\equiv r\bmod m$. If feasible, the parameter step is $m/\gcd(E,m)$ and the new output step is $a_r E/\gcd(E,m)$. Match the two center classes. Every trace is affine in the resulting parameter, so coincident traces reject everything and each other collision deletes at most one integer. Count distinct deleted roots only. In the shortcut case a left word with $o$ odd steps and a right word of length $q$ give center step $3^o2^q$.

**PROVED / CHECKED.** Put $h_j=\lceil j\log_3 2\rceil$. The successive differences prescribe parity. The prefix slopes $P_j=3^{h_j}/2^j$ lie in $(1,3)$ for $j>0$ and attain new minima tending to one by irrational rotation. Choose a record $p$ with $P_p<1+\epsilon/2$. Every proper nonempty prefix beats $P_p$. Repeat the word $K$ times. Every parity word is realized on a progression of step $2^{Kp}$. For large starts along it each within-block ratio tends to the corresponding prefix slope. Distinct full prefix slopes exclude collisions except at finitely many starts.

## Limits

**CHECKED.** The start depends on $K$. For repeated $Dx'=Ax+C$ with coprime $A>D\ge2$ and positive integral $C$, the quantity $H=(A-D)x+C$ obeys $DH'=AH$. Thus $D^K\mid H_0$, impossible for all $K$ at one positive start. The finite records need not be future minima of the full orbit.

## Tried on

- **ARGUED · Collatz conjecture (2026-12-28), worked as a counterexample to local exclusion.** Require a fixed seed or an absolute sublinear gap estimate before using finite bridge bounds.
- **ARGUED · Yang–Mills (2026-12-28), no direct use.** The quantifier warning applies to choosing a physical side anew at every cutoff. Wilson data have no evident residue-word parametrization.

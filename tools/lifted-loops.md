---
name: Tracking loop normalization through a prime cyclic cover
does: Turn a fixed-state count and a congruence for connected lifts into a stronger quotient congruence.
use_when: A prime cyclic action permutes states and the only nonlocal weight counts components.
kind: counting
field: Periodic links and state sums
status: proved
checked: CHECKED by Codex. Recomputed the exponent defect for a general normalization and both parity cases.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jones-periodicity-criterion.html — §3, HS 2.4 (4a–c), §§5–6, HS 2.5 and 2.9–11
found: 2026-12-28
---

## Statement

PROVED for Jones diagrams, with CITED cover and parity results. CHECKED general state-sum form. Work in a commutative ring with loop weight $\delta$. Let $p$ be prime. A finite upstairs state set carries a weight-preserving $C_p$ action. Its fixed states correspond bijectively to downstairs states $s$. If the downstairs summand is $a_s\delta^{c_s-b}$ assume the fixed lift contributes $a_s^p\delta^{\tilde c_s-b}$, where exactly $f_s$ of its $c_s$ base loops lift connectedly and each other loop has $p$ lifts. Require nonnegative exponents. If $r\ge1$ divides $f_s-b$ for every $s$, then
$$Z_{\rm up}\equiv Z_{\rm down}^p\pmod{(p,\delta^{r(p-1)}-1)}.$$
For a nonempty oriented smooth link in $\mathbb R^3$ disjoint from the axis and invariant with directions under rotation by $2\pi/p$, take the quotient by that rotation and $\delta=-t^{1/2}-t^{-1/2}$. Use $r=1$ always. For $V$ ($b=1$) use $r=2$ for odd axis linking in $\mathbb Z[t^{\pm1/4}]$. For $\delta V$ ($b=0$) use $r=2$ for even linking in $\mathbb Z[t^{\pm1/2}]$.

## Why it works

CHECKED. Nonfixed orbits contribute multiples of $p$. Frobenius distributes over the lower sum. The exponent difference is
$$p(c_s-f_s)+f_s-b-p(c_s-b)=(p-1)(b-f_s).$$
In the quotient $\delta$ is invertible. A single connected lift with $c_s=f_s=1$ gives difference zero for $b=1$ and $1-p$ for $b=0$. Thus changing normalization can destroy the extra factor two. In the source the writhe scales exactly by $p$.

## Limits

I did not check equivariant diagram existence or the geometric linking-parity step. Composite periods allow shorter orbits. The congruence is about coefficients and need not bound any real evaluation.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED, failed as a real pressure bound. A doubling symmetry can remove even orbits modulo two while the same positive weights add in $Z$. Arbitrarily large positive multiples of two have identical residue.

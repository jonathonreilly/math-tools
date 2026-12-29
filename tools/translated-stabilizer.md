---
name: Moving a vector stabilizer inside a character stabilizer
does: Trade a linear constituent for a smaller stabilizer after translating the vector within a coprime orbit.
use_when: A vector belongs to several weight spaces and no regular orbit is available.
kind: algebraic
field: Finite group theory
status: proved
checked: CHECKED by the reader, the abelian orbit quotient and strictness by projection.
source: https://arxiv.org/pdf/2612.40255 §1.1, Lemmas 1.1–1.2, pp. 3–4 and §2.2, p. 5
found: 2026-12-26
---

## Statement

**PROVED** Let a finite group $B$ act by automorphisms on a finite $r$-group $P$, $r$ prime, $r\nmid |B|$. Suppose $P\rtimes B$ acts on a set, $v$ is a point and $\theta$ a linear character of $P$ trivial on $P_v$. Some $w\in P v$ satisfies
\[
 B_w\ \le\ \operatorname{Stab}_B(P'w)\ \le\ B_\theta ,
\]
where $P'$ is the commutator subgroup. For a module over a splitting field of characteristic different from $r$, if $v$ has a nonzero $\theta$-component then the kernel condition holds. With the same component hypothesis, if the module has zero $B$-fixed space then $B_w<B_\theta$.

## Why it works

**CITED** With $I=\operatorname{Stab}_B(Pv)$, coprime complement conjugacy supplies $v_0\in Pv$ fixed by $I$. **CHECKED** The $P'$-orbits are the $I$-set $Q=P/(P'P_{v_0})$, and $\theta$ descends. For $H\le I$, the numbers of $H$-fixed elements and characters of $Q$ coincide because the averaging projection splits $Q=Q^H\oplus[Q,H]$. Descending subtraction gives equality for exact stabilizers, so a $P'$-orbit realizes $I_\theta$. Its full stabilizer lies in $I$. If $B_w=B_\theta$, sum the nonzero $\theta$-projection of $w$ over cosets of $B_\theta$. Distinct weights prevent cancellation, contradicting the fixed-space hypothesis.

**PROVED** The paper minimizes a subgroup-chain rank over translates by all earlier tower stages. This keeps the step usable when a particular translate is required later.

## Limits

In modular characteristic the dual here must still have all roots of unity needed for $Q$. The point-stabilizer conclusion need not identify a regular orbit. I did not audit the nonlinear character estimates of §§9–13.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No direct use. A continuous gauge orbit lacks the finite coprime averaging and subgroup-chain budget.

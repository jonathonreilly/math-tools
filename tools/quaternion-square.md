---
name: Quaternionic block detection by nearly extremal squares
does: Detect a multiplicity-one quaternionic summand of prescribed minimum size from approximate four-cycle data.
use_when: Real, complex and quaternionic factors can imitate each other in individual Gram readings.
kind: rigidity
field: Operator algebras and arithmetic geometry
status: proved
checked: Codex · checked both Gram losses and the dimension cutoff at d equal to one
source: https://hexagonmath.org/2612.09402v1 §1, block inverse test
found: 2026-12-29
---

## Statement

PROVED · Let the ambient space be a finite or countable Hilbert sum of square matrix blocks over $\mathbb R,\mathbb C,\mathbb H$, each repeated a positive integer number of times. Use the sum of real Hilbert–Schmidt products, with identical matrices required in the copies. Put $m=4d$ for integer $d\ge1$. Assign independent unit arrays $C_{pj}$ to rows $s,s',t$ and columns $a_i,b_i$ ($1\le i\le m$), and also row $t'$ at $a_1,a_2,a_3$. Write
$$X(p,q;j,k)=\langle C_{qj}^*C_{pj},C_{qk}^*C_{pk}\rangle.$$
Require $X(s,s';a_1,j)=1$ for all other columns, $X(t,t';a_1,a_i)=1$ for $i=2,3$, $X(s,t;a_i,b_i)=1$ for all $i$, and $X(s,t;a_i,a_j)=0$ for all $i<j$. Exact feasibility and feasibility within $1/(8m)$ per target both characterize the presence of a quaternionic block of size at least $d$ and repetition one.

## Why it works

PROVED · At tolerance $\epsilon=1/(8m)$ the first tests force a common right singular line $P$ for row $s$ up to squared loss $4\epsilon$. Indeed the anchor times every adjoint has norm at least $1-\epsilon$ by trace cycling and Cauchy–Schwarz. Its leading squared singular value exceeds $1/2$, ruling out repetition. Its remaining squared mass is at most $2\epsilon$. The second tests give a line $P'$ for the first three entries of row $t$.

CHECKED · The real Gram of $k$ products $Y_i=C_{ta_i}^* C_{sa_i}$ has floor $1-(k+1)\epsilon$. Projecting each on the right costs at most $4k\epsilon$ by the trace of the lost Gram. All $m$ remain independent. For the first three project also on the left by $P'$, leaving floor $1-28\epsilon>0$. That corner has real dimension at least three, forcing a common quaternionic block. Its one-column dimension is at least $m$.

Conversely choose $m$ real orthonormal quaternion columns $u_i$ in that block with the first three $e_1q_i$ for $q_i=1,i,j$. For a fixed unit column $w$, use $ww^*$ in the first two rows, $wu_i^*$ at both columns of pair $i$ in row $t$ and $w\bar q_i w^*$ in row $t'$.

## Limits

The arithmetic cut identification in §§2–3 is additional input and was not checked. For odd repetitions above one see [skew-pencil](skew-pencil.md). Its hypotheses are different.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No direct gap bound. Distinguish a quaternionic color block from its gauge-invariant tensor products first. Failure of the first near-extremal square already rules out applying this test to a proposed set of observables. Untested.

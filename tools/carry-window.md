---
name: Excluding carries with a short residue cycle
does: Certify an entire digit shift using finitely many scaled leading residues and a tail bound.
use_when: A polynomial in a large base power becomes sparse after clearing denominators.
kind: algebraic
field: Digital number theory
status: proved
checked: Codex rederived the forbidden interval and the two uniform tail bounds by hand and kernel-checked the residue arithmetic in Review.carry
source: https://hexagonmath.org/2612.05941v1 pp. 1–2, Lemma 2 and Theorem 1
found: 2026-12-22
---

## Statement

PROVED for the last digit in base 47, CHECKED in this form. Let integers $b\ge2,\ 1\le s<b,\ z\ge0,\ 0<D<M,\ M\mid bD,\ sD<M$ be given. At each position $0\le j<N$ write $\lfloor Dz/b^j\rfloor=P_j+t_j$, with integers $0\le t_j\le T_j$. If
$$
(P_j\bmod M)+T_j < M-sD
$$
at every position, adding $s(b^N-1)/(b-1)$ to $z$ creates no carries. Residues are least nonnegative.

## Why it works

CHECKED. A digit at least $b-s$ would place the scaled floor within the last $sD$ integers strictly before a multiple of $bD$, forcing residue at least $M-sD$. Choose $M\mid b(b^h-1)$ so positive powers repeat after $h$ steps.

PROVED example. With $m$ positive odd, $q=47^m,\ x=(21q+25)/92,\ y=(25q+21)/92$, both roots are integral since $q=47\bmod92$. Their squares differ by $(q^2-1)/46$. Use $D=92^2,\ M=17296,\ h=2$. For $z=x^2$, take $P_j=(441q+1050)47^{m-j}$ below $m$, and $441\cdot47^{2m-j}$ from $m$ through $2m-1$. Dropping the last term 625 or the last two terms $1050q+625$ before division costs at most 625 or 1675. The two residues of powers give leading residues at most 5593, leaving $7268<8832$ for the test with $s=1$.

## Limits

The test is sufficient. A long residue period or a large discarded term can erase the gain. The linked formalization of the whole family was not replayed.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. No direct use seen. The control is arithmetic and supplies no estimate of transfer weight.

---
name: Parity counting with forward reinjection
does: Control the reciprocal tail of all distinct odd inputs along any accelerated Collatz segment.
use_when: Too many small inputs would force many distinct future images into a smaller range.
kind: counting
field: Discrete dynamics
status: proved
checked: CHECKED by Codex by deriving the counting recurrence and geometric tail
source: https://hexagonmath.org/2612.09500v1 Lemma 4.1 p. 12, application in Lemma 4.2 pp. 13–14
found: 2026-12-29
---

## Statement

PROVED. Let \(U(z)=(3z+1)/2^{v_2(3z+1)}\) on positive odds. In a finite or infinite forward segment with distinct step inputs (the terminal output need not be distinct), put \(T_Y=\sum_{z\ge Y}\log(1+1/(3z))\) over the inputs. For integral \(Y\ge1\),
\(Y T_Y^{25}\le256\cdot25000^{25}\).

## Why it works

Write N(m) for the count below \(2^m\). The m shortcut parities (divide once at each step, first replacing odd z by \(3z+1\)) determine z modulo \(2^m\) by cancelling an odd multiplier at each step. Words with at least k odd steps number at most \(3^m/2^k\) by weighting each odd letter by two. Otherwise the k-th accelerated output uses more than m divisions, so is below \(3^k+(3/2)^k\) by the affine recursion. Except for the last k inputs these images are distinct inputs. Hence \(N(m)\le N(l)+k+3^m/2^k\) if \(2\cdot3^k\le2^l\).

Use \(m=8(j+2),l=m-8,k=5j+4\). With \(R=6561/32\), induction gives \(N(8j)\le70R^j\) since \(70R+5+3^{16}/16\le70R^2\) and \(5j+4\le5R^j\). Summing shells with weight \(1/(3z)\) gives \(T_{256^j}\le25000(R/256)^j\). Round Y down and use \(256(R/256)^{25}<1\).

## Limits

Repeated cycles invalidate reinjection. The bound even permits escaping orbits with finite energy. I did not verify the convergence of all component masses.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No use seen. Repeated states and continuous link variables defeat the injective residue count.
- Collatz conjecture (2026-12-29) — open. Controls energy on a hypothetical wandering orbit, leaving its existence undecided.

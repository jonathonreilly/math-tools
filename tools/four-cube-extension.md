---
name: Seven statistics for a four-point cube extension
does: Decide and construct a Hamming contraction from four prescribed images.
use_when: Integer cut columns must be transformed without copying data wires.
kind: construction
field: Metric geometry
status: proved
checked: CHECKED by Codex on column inversion, odd cuts and the missing-split gate cases.
source: https://hexagonmath.org/pdf/2612.08167v1 pp. 1–7, Theorem 1.1, (2)–(6), Lemmas 2.3–2.4
found: 2026-12-26
---

## Statement

PROVED. For lists \(x_1,\ldots,x_4\in\{0,1\}^n,\ y_1,\ldots,y_4\in\{0,1\}^m\), repetitions allowed, use Hamming distance and \(C(x)=\min_z\sum_i d(x_i,z)\) over the whole cube. Put \(s_{ij}=d(x_i,x_j)-d(y_i,y_j)\), \(t=C(x)-C(y)\). A 1-Lipschitz extension on the whole cube exists iff every \(s_{ij}\ge0,\ t\ge0\), and when \(t=0\) every \(s_{ij}\) is even.

## Why it works

CHECKED. A minimizing center maps to a center when costs tie, with each radius unchanged. Bipartite parity gives the last test. Orient columns up to complements, dropping constants. Singleton counts \(a_i\) and balanced split counts \(b_{ij|kl}\) satisfy
\(2a_i=\sum_{j\ne i}D_{ij}-C,\ 2b_{ij|kl}=C-D_{ij}-D_{kl}\).
The odd losses form one cut. Let \(e_i,q_B\) indicate this singleton or balanced cut, zero for the empty cut. Set \(v_{ij}=\lfloor s_{ij}/2\rfloor,\ P=\lfloor t/2\rfloor-\sum q_B\). Then
\(a_i=a'_i+e_i+\sum_jv_{ij}-P,\ b_B=b'_B+q_B+P-v_{ij}-v_{kl}\), with primes the target.

While \(P>0\), choose a positive edge from each missing split, reduce its \(v\) by one and reduce \(P\) by one. Consume one of each present split and change singletons by one minus selected degree. With zero missing, send the four parity corners to distinct units and the other corners to zero. With one missing, use the square sending the opposite corners outside the chosen edge to two units and the others to zero. With two missing use XOR at the meeting singleton. With three use NOR on a triangle or discard two central singletons of a star. Choose only feasible operations by checking the at most eight edge choices. Lemmas 2.3–2.4 guarantee one or termination by deleting surplus columns. At \(P=0\) combine \(v_{ij}\) singleton pairs by OR and delete the reserved odd cut. Each gate contracts edges and leaves other wires untouched.

## Limits

A reserved column need not be present until the end. Four units in a four-cube and the even three-bit words have pair distances two but costs four and six. Mapping the former to the latter fails. I did not check the optimal ternary count or arbitrary-host results.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Four replica label contractions would also need to preserve the Wilson law.
- Holographic entropy cone (2026-12-26). ARGUED. Test candidate contraction proofs on every four-row restriction. A cost increase survives all repetitions. A parity obstruction alone disappears on doubling. This does not decide the many-row problem.

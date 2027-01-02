---
name: Retaining missing cuts in a common-neighbour moment
does: Converts a local triangle inequality into simultaneous control of degree variance and missing cuts.
use_when: A density bound discards the exact defect needed by a stability argument.
kind: comparison
field: Extremal graph theory
status: proved
checked: Codex expanded both affine endpoints and checked the triangle permutation.
source: https://github.com/Javilop/erdos-917-critical-graphs/blob/8403069a05d2ada46b0f8c7b2649d2bd79383936/paper.pdf pp. 1–2 and 4–5, Lemma 2 and equation (3)
found: 2026-12-26
---

## Statement

**PROVED** In any nonempty finite simple graph on \(n\) vertices, average vertices with weight \(1/n\) and ordered edges with \(1/n^2\) (write \(V,E\) for these sums). Put \(C_x=V(G)\setminus N(x)\), \(d_x=|C_x|/n\), \(D=Vd\). On edges write \(t=|N(x)\cap N(y)|/n,\ w=|C_x\cap C_y|/n,\ g=n^{-1}\sum_{z\sim x,y}d_z\). Then
\[
 V(d-1/3)^2+\tfrac3{10}Ew\le\tfrac23(D-1/3)+E(t^2-g)_+.
\]
For \(P_x=n^{-1}\sum_{y\sim x}w_{xy}\), the three parts \(C_x,N(x)\cap C_y,N(x)\cap N(y)\) have at most \(n^2(P_x+P_y)\) missing cross pairs. Each has relative size at least \(1/3-|d_x-1/3|-|d_y-1/3|-w\).

## Why it works

**CHECKED** With \(u=d_x+d_y\), permutation of ordered triangles gives \(Eg=E(tu/2)\). Subtract \((2/3-u)/2+3(t+u-1)/10\) from \(t^2-tu/2\). This is affine in \(u\in[1-t,2(1-t)]\), with endpoint values \(3(t-1/3)^2/2\) and \(2(t-17/40)^2+13/2400\). Use \(w=t+u-1\) and \(E(u/2)=V[d(1-d)]\). For the partition, \(n^2 P_x\) counts misses from \(C_x\) to \(N(x)\) exactly. The second cut covers remaining misses.

## Limits

A small positive-part error must be proved separately. I did not check the external asymptotic clique lemmas used for six-critical graphs.

## Tried on

- Erdős 917 (2026-12-26) — PROVED paired with [witness descent](witness-descent.md) in the paper.
- Yang–Mills (2026-12-26) — ARGUED no use without an analogue of the local excess bound. A nonnegative cut defect alone gives no contraction.

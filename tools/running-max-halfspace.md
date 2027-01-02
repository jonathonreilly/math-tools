---
name: Opening a half-space with a running maximum
does: Straighten a bounded sequence into a nonnegative scalar and a second sequence with a null correction.
use_when: The space has a copy of c₀ with no available projection onto that copy.
kind: construction
field: Nonlinear Banach geometry
status: proved
checked: Assistant checked the inverse at nonzero limsup and the lift through a coordinate extension
source: https://arxiv.org/pdf/2612.36990 §4 Prop. 4.1 and Thm 4.2 pp. 16–17
found: 2026-12-29
---

## Statement

PROVED. Take real \(X=c_0\) or \(\ell^\infty\). For \(a\in\mathbb R,\ x\in X\) set
\[
 M_1=a,\quad M_{n+1}=\max(M_n,x_n),\quad b=\sup M_n,\quad r_n=M_n-b.
\]
Then \((a,x)\mapsto(s,y)\) with \(s=b-\limsup x_n,\ y_n=-x_n+r_n+r_{n+1}\) is a positively homogeneous bi-Lipschitz bijection onto \([0,\infty)\times X\) and \(x+y\in c_0\). With input max norm and output sum norm 7 and 5 suffice in the two directions. Invert via
\[
 b=s-\liminf y_n,\quad r_n=\min(0,b+\inf_{j\ge n}y_j),\quad
 a=b+r_1,\quad x_n=-y_n+r_n+r_{n+1}.
\]

## Why it works

CHECKED. In reverse \(r_n\uparrow\min(0,s)=0\). The recurrence \(\min(r_{n+1},b+y_n)=r_n\) is equivalent to \(\max(r_n,x_n-b)=r_{n+1}\). The correction tends to zero and recovers the correct limsup even for a constant negative sequence. Each extremum is 1-Lipschitz. Forward the two coordinates cost 2 and 5. Backward the maximum change is at most \(2|\Delta b|+3\|\Delta y\|_\infty\).

PROVED. Given an isomorphic embedding \(j:c_0\to Y\) in a real Banach space, extend its inverse coordinates by Hahn–Banach to a bounded \(Q:Y\to\ell^\infty\). Apply the map to \((a,Qh)\) and output \((s,-h+j(y+Qh))\). Applying \(Q\) recovers \(y\), so the reverse construction works. No projection onto \(j(c_0)\) is required.

## Limits

ARGUED. This supplies a concrete half-space map complementing the library's correction-lift lemma. The separate smooth-tail construction for intermediate \(p\) does not follow from these extrema.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no use identified. A change of coordinates on bounded data supplies no Haar density estimate.

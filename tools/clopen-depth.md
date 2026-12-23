---
name: Clopen depth and the limiting coordinate
does: Forces a distortion inequality by raising a test function on successively smaller clopen sets.
use_when: An embedding into convergent sequences hides large coordinates that drift to infinity.
kind: bound
field: Banach space geometry
status: proved
checked: CHECKED by Codex, pointwise sign inequality and induction slack by hand
source: https://arxiv.org/pdf/2612.33264v1#page=8 (Lemma 3.2, pp. 7–9)
found: 2026-12-22
---

## Statement

PROVED. Let $K$ be compact Hausdorff, $T:C(K,\mathbb R)\to c$ an isomorphism onto the real convergent sequences with $\|T^{-1}\|=1$. Write $r=\|T\|$, $L(f)=\lim Tf$, $Q=\|L\|$. Depth zero means nonempty, and depth at least $p$ means containing infinitely many pairwise disjoint clopen sets of depth at least $p-1$. On clopen $W$ of depth at least integer $p\ge1$ suppose $u,v,h\in C(K,\mathbb R)$ satisfy $u\ge s$ and $v=1$ on $W$, $|v|+|h|\le1$ everywhere. If $a,b,R>0$, $s$ real, $\|Tu\|<R$ and
$$2|Lu|+\max\{a(r+|Lv|-|Lh|),b(r-Q)\}<2R,$$
then $s+a+(p-1)b<R$.

## Why it works

CHECKED. For child indicator $z$, both $2z-v\pm h$ have sup norm at most one. Hence $2|Tz|\le r+|Tv|-|Th|$ coordinatewise. This controls the tail of $T(u+az)$ strictly below $R$ uniformly. On each finite head disjoint indicators have images tending to zero by signing their partial sums. Choose a child of $L$-variation below $\eta$, then a unit-ball $h'$ vanishing there with $Lh'>Q-2\eta$. Replace $(u,v,h)$ by $(u+az,z,h')$ and use step $b$ thereafter. The second margin pays $(2a+3b)\eta$. At depth one use $\|u+az\|\le\|T(u+az)\|$.

## Limits

Strict slack and real signs matter. I did not check all optimal constants in the ordinal applications.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. SU(2) configuration space on a finite lattice is connected, so there are no disjoint nonempty clopen branches.

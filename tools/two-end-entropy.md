---
name: Exchangeable end blocks cancel completion entropy
does: Charge both ends of a random exposure by one second moment and pay ordinary choice bounds only in the middle.
use_when: The prefix and suffix have identical marginal laws and the exposed prefix determines the final resource set.
kind: counting
field: Design enumeration
status: proved
checked: Distribution-free entropy cancellation (Codex, by hand)
source: https://hexagonmath.org/2612.08276v1 §2 Theorems 2.1(i) and 2.2 pp. 5–7
found: 2026-12-26
---

## Statement

PROVED for ordered matching decompositions. CHECKED general version. A random labeled tuple $M$ partitions a fixed finite resource set into $R$ pieces, each with prescribed allowed choices (including any internal decorations). Independently permute labels uniformly by $\pi$. For an ordered block of labels $I$, let $c_I(U)$ count legal disjoint blocks with union $U$. For $1\le s\le R/2$, $I$ the first $s$ labels, and $N_t$ an upper bound on the number of possible pieces at step $t$ given the previous choices and $\pi$,
$$H(M)\le\mathbb E_\pi\log\sum_U c_I(U)^2+\sum_{t=s+1}^{R-s}\mathbb E\log N_t.$$
Use natural logs. The tuple distribution need not be uniform.

## Why it works

Condition on $\pi$. Give a first block $x$ weight $c_I(U_x)$, making total weight $\sum c_I^2$. Relative entropy bounds its entropy by the log total minus $\mathbb E\log c_I(U_x)$. Expose the middle by support size. The last union is the exact complement, so the final conditional entropy is at most $\mathbb E\log c_{I'}(U_{\rm last})$. Upon averaging over the independent ordering the two expectations coincide. Independence between end blocks is unnecessary.

## Limits

The second moment may be large. The paper's sharp estimate uses further matching bounds which were not rechecked. Adaptive revelation may destroy the cancellation.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. In a positive expansion exposing layers, check whether residual boundary data determine the final union and whether permutations preserve the joint labeled law. A signed or nonexchangeable time-ordered amplitude fails this direct application.
- Enumeration of higher Steiner systems (2026-12-26) — ARGUED, untested. Try exposing parallel classes. The first obstacle is bounding the two-decomposition count.

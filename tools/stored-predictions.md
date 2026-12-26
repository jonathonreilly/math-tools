---
name: Two-stage exploration with stored predictions
does: Converts a joint continuation error before exposure into a uniform bound on failed adaptive tests and prescribed bad sets.
use_when: The overlap of a parent and child region is fresh only before testing the parent.
kind: local-to-global
field: Block percolation
status: proved
checked: CHECKED here by conditioning at the two different reveal times and induction over visits to a fixed set.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-bond-and-site-percolation-on-the-cubic-lattice-September-24-2026/paper.pdf — §§4–6, extension, two-cube comparison and adaptive exploration. Also https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/No-percolation-at-criticality-on-quasi-transitive-graphs-September-24-2026/paper.pdf — §9, corridor exploration
found: 2026-12-22
---

## Statement

**PROVED** (abstract exploration step). Process distinct sites adaptively in discrete time, each next site and at most $d$ prospective children known given the pre-test history $\mathcal F$. In the expanded history $\mathcal F^+$ the incoming event $H$ is decided. For each prospective continuation $C_x$ let $b_x=P(C_x\mid\mathcal F^+)$. Assume at every tested site
$$P(H\mid\mathcal F)\ge1-\delta,\qquad P(H\cap C_x^c\mid\mathcal F)\le e,\qquad 0<\delta<1.$$
Pass exactly when $H$ holds and all $b_x>1-\delta$. For iteration, the stored prediction for a chosen child must remain a lower bound when that child is tested. Failure has conditional probability at most $f=\delta+de/\delta$. For any deterministic $k$ distinct sites the chance that all are processed and fail is at most $\min(1,f)^k$.

## Why it works

**CHECKED.** The tower property gives $\mathbb E[1_H(1-b_x)\mid\mathcal F]\le e$. Charge $\delta$ for each low prediction on $H$ and union bound. At the $j$th processing time of the prescribed set, the next index and failures of the previous $j-1$ are known before revelation. Sum over all finite possible times and iterate. There is no conditioning on eventual visitation. If $0<de<1$, taking $\delta=\sqrt{de}$ gives $2\sqrt{de}$.

**PROVED.** In the cubic application a layer with many accessible entrances is chosen by disjoint closure events. Exterior bits choose separated entrances, interior bits define a high-quality relay set. After averaging over the exterior apply joint gluing conditional on the interior alone. Thirteen consecutive transfers give $e=13\eta$, $d=4$. Pending children have private unrevealed cubes and incoming interfaces. A length-$n$ boundary has a matching of size at least $n/7$ (one edge deletes at most seven incident candidates). At most $2n3^n$ contours and two endpoint choices per matched edge give the sufficient bound $\sum_{n\ge1}2n3^n(2f)^{n/7}<1$ for positive survival, assuming a good root and all exterior neighbors of a finite good set tested and failed.

## Limits

Revealing part of a pending child's private region can invalidate its stored prediction. A high unconditional continuation probability after averaging over histories is insufficient. The particular lattice inequalities for the thirteen rectangles and the general graph quotient geometry were not independently checked.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Track probabilities of preserving a small transfer defect across buffered blocks. Before estimating any contour, expose an adjacent block and test if the old prediction survives conditioning on its boundary links. The Wilson specification gives locality after fixing the boundary, without ensuring the old bound survives. Errors must stay uniform as the mesh changes.

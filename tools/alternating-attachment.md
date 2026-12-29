---
name: Attaching alternating arms with separate conditioning
does: Compare a rare arm event to simultaneous visits of boundary interfaces at fixed cost.
use_when: Prescribed crossings have opposite monotonicities and the global event lacks an FKG sign.
kind: local-to-global
field: Planar random-cluster models
status: proved
checked: CHECKED by Codex on the two conditional inequalities and the pairing implication
source: https://hexagonmath.org/2612.07436v1 §§2–3 and https://hexagonmath.org/2612.07444v1 §§2 and 8
found: 2026-12-28
---

## Statement

PROVED. On the square lattice at $p=\sqrt q/(1+\sqrt q)$, $1<q<4$, let $\pi_k(r,R)$ be the infinite-volume probability of $k$ disjoint alternating open primal and open dual arms across the square annulus of sup radii $r,R$. Use simply connected interior lattice approximations to the radius-$N$ disk with $k$ marked medial boundary points converging after rescaling in marked Carathéodory sense to distinct ordered marks. Wire alternate arcs, leaving the others free. For $0<L<1/32$, $R=\lfloor LN\rfloor$, all large $N$ and integers $r_0\le r\le R/M$,
\[
 P(\text{all } k/2\text{ exploration interfaces hit }[-2r,2r]^2)\ge c\,\pi_k(r,R).
\]
For $k=4$ take some fixed $M\ge32$. For $k=6$ take $q=2,M=32$ and include the event that each pair bounds one free arc. Constants depend on $q$, marks and $L$, independently of the ratio.

## Why it works

Four arms. Restrict separated endpoint fences to one of at most $2\cdot17^4$ bins with types. Cross each fence transversely and continue by fixed corridors. If the resulting arm event $F$ increases on primal corridor variables and decreases on disjoint dual variables, conditional FKG first gives $P(FC_P)\ge c_P P(F)$ and then $P(FC_PC_D)\ge c_D P(FC_P)$. Each $c$ is a crossing lower bound uniform over the exterior.

Six arms. Expose separated arms leaving disjoint dual zones unobserved. Condition outside each successively, then use FKG for the remaining primal connections and an inner circuit. This costs $c_{\rm RSW}^9 c_{\rm cir}$ after separation and measure comparison. The circuit joins all three wired arcs internally. No interface may separate two of them, forcing the free-arc pairing. A connector between neighboring arms along the inner boundary must meet the separating interface.

## Limits

CITED separation, mixing and uniform crossing inputs. CHECKED the conditional probability multiplication given the zones. I did not reconstruct every lattice corridor. External identification alone cannot force the pattern. Keep radius ratio fixed in the scaling limit, then iterate using quasi-multiplicativity. For the four-arm exponent with general $q$ the paper assumes interface convergence. The lattice attachment itself does not require convergence.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. A positive association inequality for the proposed conditional variables and a replacement for planar separation are both missing. A single conditional negative covariance would rule out the former.

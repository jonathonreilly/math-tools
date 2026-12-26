---
name: Preserving local observations when a cycle closes
does: Extend all old affine readouts across a component merger while constraining only shifts visible around a cycle.
use_when: Many components can merge but at most one old component can detect the seam.
kind: local-to-global
field: Finite model theory
status: proved
checked: Codex checked the restriction and extension argument and the obstruction from two independent visible shifts.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-complexity-of-identifying-a-graph-by-Weisfeiler-Leman-refinement-September-25-2026/paper.pdf §5, exact projection | https://github.com/openai/math/blob/25d68c071b/preprints/Unconditional-time-lower-bounds-for-Weisfeiler-Leman-equivalence-September-25-2026/paper.pdf §3, corner graphs and exact projection | https://github.com/openai/math/blob/25d68c071b/preprints/Variable-dimension-Weisfeiler-Leman-equivalence-on-general-and-subcubic-graphs-September-25-2026/paper.pdf §4, changing shifts
found: 2026-12-26
---

## Statement

PROVED in the block constructions. CHECKED abstract form. Work over $\mathbb F_2$. An old graph sits inside a larger one. A vertex $v$ has type $t$ with vector space $E_t$ and arbitrary potential $M_v\in E_t$. Each connected component chooses one allowed system of shifts $h_t\in E_t$ from a nonempty set. A horizontal edge within type $t$ reads $M_v+M_w+\omega_e h_t$, with fixed marker bit $\omega_e$. A vertical edge between types $t,u$ reads $L_t M_v+L_u M_w$ for edge-specific linear maps to a common space. Its marker is zero. All allowed systems satisfy the same affine constraint $L_t h_t+L_u h_u=b_e$ there.

Call an old component visible if a closed walk has odd marker sum. Assume each new system restricts to an allowed system on each old component it meets, and every simultaneous choice on the visible old components extends to a new system in each containing component. Then the possible new readout lists project **onto exactly** the old lists.

## Why it works

PROVED. Retain shifts on visible components. Elsewhere integrate the marker along paths to get bits $s_v$ with $s_v+s_w=\omega_e$. Put $g_t=h'_t+h_t$ separately on each old component. Change $M_v$ to $M_v+s_vg_t$. Horizontals cancel twice and verticals see equal $s$ and $L_tg_t=L_ug_u$. New vertices are free.

In the applications $r\ge2$ rows are cyclic and a block occupies one row. Odd seam crossing forces odd traversal of every row by parity at row boundaries. A proper subset of at most $r+1$ blocks can thus retain at most one visible component. On that component extension reduces to lifting one scalar from an image set.

## Limits

CHECKED. Two disjoint marked cycles of the same scalar type can prescribe opposite sums. Joining them to share a shift fails despite separate surjectivity. The budget and actual overlap geometry matter. I did not recheck every address alignment in the reductions.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. A useful negative test for attempts to detect a center twist locally. Every contractible patch can absorb a flat sign change by a change of variables. Untested for estimating winding weights, and the same invisibility holds for abelian phases. No direct gap use.

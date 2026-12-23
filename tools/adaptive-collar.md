---
name: An adaptive inner window at the edge of a bad region
does: Decomposes a product of wide windows into positive histories with uniformly smaller final boundary data.
use_when: A constrained minimizer can amplify the held field beyond the permitted fluctuation window.
kind: multiscale
field: Constructive gauge theory
status: proved
checked: Codex checked the partition, edge condition and numerical margin by hand. The all-scale energy and entropy bounds were not independently verified.
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §5.2 pp. 15–16, Fig. 1 and (5.2), §6.6 and §§9.1, 9.4.
found: 2026-12-22
---

## Statement

**PROVED · combinatorial step.** On a finite graph of blocks start with a held set $V_0$. At each block on its inside vertex boundary or outside it assume a wide weight $0\le W_B\le1$, with $0\le s_B\le W_B$. On the support of $s_B$ the fluctuation size is at most $C_0p$ and $s_B=W_B$ up to size $C_3p$, where $p,C_3>0$, $C_0=2C_3$. Split every untested block of the inside boundary of the current held set by
\[
 W_B=s_B+(W_B-s_B).
\]
In each branch add the closed two-neighborhood of every second-choice block to the held set and iterate. The sum of final product weights, including unchanged untested factors, equals the initial product. Every surviving inside boundary has size at most $C_0p$ **per fluctuation**. Each enlargement triggered by $B$ requires size $>C_3p$ there.

**CHECKED · cost condition.** If each failed block can be assigned a trigger, each trigger serves at most $b$ failures, and the joint energy is $\ge E$ times the number of distinct assigned triggers, $f$ failures cost at least $fE/b$.

## Why it works

**CHECKED** Each step is an exact positive split. The held set grows, a failed block becomes interior and stays there, and every block is tested at most once. If the whole graph is held the boundary is empty. With response at most $K_1 C_0 p$ from the edge and remaining error at most $C_1p/16$, $C_1=16K_1 C_0$, the new center is within $C_1p/8$. A wide plateau to $C_1p/2$ leaves $3C_1p/8$.

**PROVED** The paper first isolates violations and blocks where an earlier cut-off is not constant. It holds eleven layers around older removals and violations and two around the latter selected blocks. Near any new failure it finds a violation at nine tenths of the threshold within $O(\log h_k)$. One such element can pay for at most 27 new blocks in its three-dimensional paving. Different birth steps use disjoint energy cells.

## Limits

**CHECKED** The construction gives no small total weight on its own. A separate joint lower bound is essential, since charging the same plaquette at every scale is invalid. The boundary response requires the compressed Hessian inverse for all allowed holes.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Use for a conditional high-mode integral with a held large-field region. First test a long flat connection or a thin defect crossing many scales. Stop if a late failure lacks a local energy witness or the response grows with refinement. LANE inventory W5 addresses a different single-window proposal. This splitting rule alone does not resolve that obstruction.

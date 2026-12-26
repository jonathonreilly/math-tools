---
name: Separating solid boxes by dilating their centers
does: Realize prescribed equal-volume box bijections by compact smooth incompressible motion without any projection separation.
use_when: Boxes can obstruct every direct lifting direction and the endpoints have cross-family overlaps.
kind: construction
field: Geometric control
status: proved
checked: Codex checked obstacle radii, simultaneous deformation and localization margins.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Incompressible-Box-Transport-and-Finite-Computation-October-6-2026/manuscript.pdf §3, affine extension and solid boxes with overlapping projections
found: 2026-12-26
---

## Statement

**PROVED** Let two finite lists of rational closed axis boxes in \(\mathbb R^3\) have positive half-widths \(h_{ij},k_{ij}\), centers \(a_i,b_i\), and be pairwise disjoint within each list. If \(\prod_j k_{ij}/h_{ij}=1\) for each \(i\), a smooth compactly supported divergence-free field, zero outside times \([1/4,3/4]\), realizes \(a_i+y\mapsto b_i+\operatorname{diag}(k_{ij}/h_{ij})y\) on a neighborhood of each source in one unit of time.

## Why it works

**CHECKED** Take \(R=\max(1,h_{ij},k_{ij})\). Dilate source centers alone about the origin to a common large rational factor making center separations \(>20R\) in sup norm in both scaled families. Fixed shapes remain disjoint since a separating coordinate gap increases. Deform at those centers by the ratios to power \(s\in[0,1]\). This keeps determinant one and every half-width \(\le R\).

Park each box in turn at centers along the first axis more than \(20R\) apart and beyond both scaled lists by that margin. Only once all are parked deliver to scaled targets. Around each stationary center forbid the interior of its radius-\(4R\) cube. Replace each intersecting piece of the straight center path by a face and edge path on that cube. The cubes are disjoint and each path has box clearance at least \(2R\). Stop to all orders at corners. Contract target centers to final positions. Take a uniform collar below one eighth the minimum of \(R\) and positive within-list box gaps, omitting empty minima. Apply the moving curl formula in [normal compensation](normal-compensation.md).

## Limits

The construction uses extra space and permits large derivatives. Avoiding a given observer along all paths requires further inequalities. The paper puts nonterminal centers far to one side and checks detours there. I did not verify all its alternate observer layouts.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. Center dilation and arbitrary parking require space unavailable on a fixed compact group. The path clearance also does not control the action.

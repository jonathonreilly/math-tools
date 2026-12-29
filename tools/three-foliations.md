---
name: Three-direction compactness before a limit exists
does: Recover locally uniform convergence of normalized planar coordinates and their inverses from directional control of moving lines.
use_when: Order statistics give monotonicity but the changing coordinates could collapse at the scale of interest.
kind: rigidity
field: Discrete geometry
status: proved
checked: Codex checked the rational-grid noncollapse argument and the failure with only two directions.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-planar-halving-lines-September-25-2026/main.pdf (Section on transverse foliations, compactness lemma) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-planar-halving-lines-September-25-2026/build/sections/zoom.tex#L13-L169
found: 2026-12-28
---

## Statement

PROVED. Let \(F_j:\mathbb R^2\to\Omega_j\) be homeomorphisms onto open sets eventually containing each compact set. Set \(v_1=e_1,v_2=e_2,v_3=e_1+e_2\). Assume a fixed invertible \(P\) makes each coordinate of \(PF_j\) monotone along each oriented line of each of the three types, with signs fixed per coordinate and type across lines and \(j\). Along every subsequence, whenever \(y_j-x_j\in\mathbb R v_i,\ F_j(x_j)\to a,\ F_j(y_j)\to b\), require \(b-a\in\mathbb R v_i\). The base points may escape. Assume \(F_j(0)=0,\ |F_j(e_1)|=1\). Along a subsequence both \(F_j,F_j^{-1}\) converge uniformly on compact sets to \(\sigma\,\mathrm{id}\) with the same \(\sigma=\pm1\).

## Why it works

Forward increments lie in a fixed pointed cone. Parametrize the image line by a linear functional strictly positive there, giving a uniform Lipschitz bound in that parameter. Starting at a convergent base image, both parameter rays exhaust bounded intervals because compact target balls have compact inverse images. The moving-line condition identifies the entire limiting line. Transverse arcs must meet by planar separation (CITED), so their unique intersections converge, even when the two base images coalesce.

CHECKED. The horizontal, vertical and diagonal intersections generate integer grids from \(0,e_1\). Monotonicity bounds \(PF_j(e_1/m)\). Any limiting image \(b e_1\) generates the image of \(e_1\) after \(m\) additions, forcing \(mb=\sigma\) and excluding collapse. Squeeze each coordinate of \(PF_j\) between rational grid corners chosen for its signs. A sufficiently large circle encloses the target compact set also after mapping, so preimages stay bounded and inverse convergence follows.

## Limits

With just the axes, \(F_j(x,y)=(x,y/j)\) satisfies the other requirements and collapses. The paper takes the rank radius fixed before advancing the configuration index. Pointwise convergence at fixed source locations would not justify moving intersections. I did not independently derive its limiting gradient selection.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no use seen. Three monotone planar line families and topological separation have no evident counterpart for a space of gauge orbits.
- Planar \(k\)-sets (2026-12-28) — PROVED use to carry a positive portion of edge mass to physical coordinates. For a further improvement, test whether the estimates can be made uniform in both the rank location and the radius.

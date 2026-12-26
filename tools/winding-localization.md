---
name: Local winding versus global cellular cancellation
does: Obstruct a sphere diagram by trapping all occurrences of each cell detected by a planar winding count.
use_when: The ambient space has unknown dimension but a patch projects to a planar region of nonzero degree.
kind: counterexample
field: Geometric topology
status: proved
checked: CHECKED by Codex by summing oriented cell coefficients and testing why repeated translates matter.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Artin-group-with-no-geometric-CAT-0-action-September-23-2026/paper.pdf — §§5–6, signed counts and localization (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Artin-group-with-no-geometric-CAT-0-action-September-23-2026/build/sections/localization.tex#L109-L214)
found: 2026-12-26
---

## Statement

PROVED, finite criterion extracted from §6. Suppose an oriented finite triangulated sphere maps simplicially to a labelled triangular complex, allowing collapses. Each oriented target triangle has algebraic occurrence count zero. Assign a fixed point in the plane to each target vertex and extend affinely on each domain triangle, obtaining $q$. Let $B$ be a subdisk made of triangles and $w$ avoid all projected edges. If every triangle in $B$ covering $w$ has **all** occurrences of its target cell in $B$, then $\operatorname{wind}(q|_{\partial B},w)=0$.

A sufficient localization test is a map $F$ to a metric space, a point $y_s$ per target vertex, and a bound $d(F(p),y_s)\le C$ at every point of each occurrence with vertex $s$. Require $q^{-1}(w)\cap B\subset B'\subset\operatorname{int}B$ and $d(F(B'),F(S^2\setminus\operatorname{int}B))>2C$.

## Why it works

Any other occurrence shares the same labelled vertex, so a point there outside the open disk would be within $2C$ of a detected point. The strict separation excludes this. Add the winding numbers of all triangle boundaries in $B$. Internal edges cancel. A covering triangle contributes its occurrence sign times the fixed planar orientation of its target. Regrouping by target gives a sum of zeros. A boundary uniformly closer to a simple rectangle than the rectangle's distance to $w$ instead has winding $\pm1$ and rules out the diagram.

## Limits

CHECKED the sphere formed by doubling a triangulated disk. The two copies have zero global count but one copy can wind once. Localization cannot be dropped. A group translate must be part of the label if it changes projected coordinates. Vertex-only error bounds need an extra diameter allowance. I did not independently construct the sector disk and outer cap.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no direct use. Neither an identically zero signed cell count nor metric separation of all occurrences follows from Wilson weighting. A signed cancellation would not bound the positive partition mass.

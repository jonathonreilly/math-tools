---
name: One-sided Taylor bounds around moving equality points
does: Certify a nonsmooth maximum by retaining linear cusp losses and only one quadratic direction.
use_when: A direct interval bound straddles zero at tied active constraints and a smooth flex.
kind: computation-to-proof
field: Discrete geometry
status: proved
checked: CHECKED by Codex by expanding the radial integral remainder including the mixed term once.
source: https://github.com/LeeMarshall1113/ai-math-results/blob/5f6ca518c9f6c6747fef93ed766ecdb41a6db4a8/results/allodd-polygons/README.md and https://zenodo.org/records/25554414/files/allodd-paper-r3.14.md §6 and Appendix D.1–D.2 (G87)
found: 2026-12-26
---

## Statement

PROVED (local criterion). At each parameter use coordinates centered at its true extremizer candidate. Write \(u,v\) for absolute values of the two transverse coordinates and \(z\) for the signed flex. In each closed sign quadrant let \(f\) agree with a \(C^2\) branch along all radial segments in \(W=6z^2+u+v\le w\). Require \(f(0)=f_z(0)=0\) exactly, and write \(g_u,g_v\) for the two inward derivatives there. Cover by closed cells. For a desired \(s>0\) require a strict negative upper bound on \(f+sW\) or strictly negative upper bounds on all three expressions
\[
 H_{zz}/2+6s,\qquad
 g_u+s+H_{uu}u/2+H_{uv}v+H_{zu}z,\qquad
 g_v+s+H_{vv}v/2+H_{zv}z.
\]
Here \(H\) ranges over interval hulls of the branch Hessian of \(f\) on the **whole radial sweep** of the cell and the coordinates range over the cell. Then \(f\le-sW\) throughout with strict inequality away from zero. The source uses \(s=1/20\) for this shape.

## Why it works

CHECKED. Insert \(H=2\int_0^1(1-t)D^2f(tx)\,dt\). Multiplying the brackets by \(z^2,u,v\) respectively and adding gives the Taylor formula exactly. The mixed transverse entry occurs once. To refer an external box to this proof for a moving center, enclose every center on its parameter slab in one hull. Verify the radius test on the product of box and hull in consistent lifts, splitting at wraps and slab joins.

## Limits

Zero in an interval does not prove cancellation. One must prove which facets win on the closed quadrants, with consistent branches at ties. The packing certificates and their shared-coefficient premises were not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Untested for maximizing a local Wilson comparison error at commuting links. Kill if a smooth transverse direction has zero slope or if flat holonomies leave a second null direction after quotienting. Even success would need a volume-uniform summation.
- Kuperberg double-lattice question for odd regular polygons (2026-12-26) · Open in this source. A mismatch of the contact and gap transfers would invalidate the application.

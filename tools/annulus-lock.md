---
name: Eliminating interface twists from one rigid side
does: Force zero relative twist on each annulus without assuming rigidity on both sides.
use_when: Cutting a three-manifold risks creating extra mapping classes or quotienting out legitimate ones.
kind: local-to-global
field: Three-manifold topology
status: proved
checked: Codex checked the self-gluing case and the separate roles of components and loops in the restriction fibration.
source: [Spaces of long links and knot exteriors](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.pdf) · §3.1 Lemma 3.3 p. 6 and §4 Proposition 4.2 p. 8
found: 2026-12-29
---

## Statement

PROVED. Use a compact oriented three-manifold with connected incompressible boundary $S_0$ of genus at least two as in §3 after disk cutting a connected-boundary submanifold of $S^3$. Take an inclusion-minimal undoubled decomposition by incompressible tori and proper incompressible annuli. The piece hypotheses used are these.

* Simple pieces meeting the old boundary have only negative-Euler old faces. They and interval bundles with full horizontal old boundary have trivial mapping class group fixing those faces pointwise and preserving the annular frontier, leaving frontier tori free.
* Seifert pieces have saturated old faces and vertical annular interfaces. Joining two such faces by a fibre-preserving map again gives an allowed piece, including self-joining.

Then any diffeomorphism preserving the system and fixing $S_0$ pointwise restricts on every cutting annulus to the zero class in $\pi_0\mathrm{Diff}(S^1\times I\ \mathrm{rel}\ \partial)\cong\mathbb Z$.

## Why it works

CITED relative rigidity of simple and interval pieces, equation (3.1). CHECKED. Two Seifert sides would let one omit the cut. Interpolate the prescribed endpoint fibre maps, then absorb any discrepancy by $(z,t)\mapsto(e^{2\pi i kt}z,t)$ relative to the ends. This also glues two intervals of one base orbifold. Thus some incident side is rigid. The old boundary fixes both the annulus and its side germs, even on a loop of the decomposition graph. Restrict that side's isotopy to the chosen face.

For a further cut along tori use the restriction fibration with root $W$ and fibre maps stationary on $W$. Vanishing of $\pi_0$ on the root allows support off it. Vanishing of $\pi_1$ prevents identification of different fibre classes by root loops.

## Limits

Minimality and the pointwise marking matter. A free boundary rotation can absorb an integer twist. I did not verify the cited decomposition or contractibility theorems.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. Rigidity of isotopy classes leaves continuous boundary gauge fluctuations uncontrolled.

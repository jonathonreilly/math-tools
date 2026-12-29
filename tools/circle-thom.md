---
name: Detecting odd degree after a circle pullback
does: An odd-degree sphere map remains essential after pullback to a circle bundle over a spin base.
use_when: The fibre kills the ordinary top class and a secondary obstruction must survive.
kind: counterexample
field: Geometric topology
status: proved
checked: CHECKED by Codex by a direct naturality argument in the Thom space. Thom, Wu and Steenrod formulas are CITED.
source: https://arxiv.org/pdf/2612.41366 §4, Proposition 4.1, Lemma 4.2 and Corollary 4.3, pp. 16–18
found: 2026-12-26
---

## Statement

PROVED. Let \(N\) be a connected closed spin \(n\)-manifold (\(n\ge2\)), \(p:M\to N\) a principal circle bundle, and \(q:N\to S^n\) of odd degree. Then \(q p\) is not null-homotopic. Consequently for an odd-degree map from \(N\) to a closed connected oriented \(n\)-manifold \(V\), the composite with \(p\) cannot be homotoped to miss even one point of \(V\).

## Why it works

CHECKED. A null homotopy would extend \(q\) over the mapping cone of \(p\), identified up to homotopy with the Thom space of its oriented real two-plane bundle \(E\). The pullback \(\alpha\) of the mod-two generator of the sphere would have \(Sq^2\alpha=0\) by naturality. Write \(\alpha=xu\) with Thom class \(u\) and \(x\in H^{n-2}(N;\mathbb F_2)\). Restricting to the zero section says \(x w_2(E)\) is the top generator by odd degree. By the Wu formula \(Sq^2 x=0\) on the spin base, while \(Sq^1 u=0\) and \(Sq^2u=w_2(E)u\). Cartan therefore gives \(Sq^2\alpha=xw_2(E)u\ne0\). This bypasses the paper's Postnikov-stage description. For the last claim compose with a degree-one collapse supported on a small ball around the missed point, with a pole having just that preimage.

## Limits

Spin removes the competing top square on the base. In fact the same proof needs only that square to vanish for every candidate \(x\). On a nonspin base it may cancel the bundle term. If no candidate \(x\) exists the extension is already impossible at the restriction step.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use. Essentiality of a sphere map says nothing about the size of a transition amplitude. A principal circle fibre also offers no test distinguishing nonabelian screening.
- Positive scalar curvature and macroscopic dimension (2026-12-26) — ARGUED open beyond the paper's cases. Test whether a candidate classifying map admits the required odd spherical detector and whether the Euler class evaluates primitively on a sphere, which can preserve the fundamental group under passage to the total space.

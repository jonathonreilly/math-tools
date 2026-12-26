---
name: A relative Euler number from coordinate jets
does: Eliminate arbitrary choices of insertion coordinates by pairing a second-jet curvature with a first-jet boundary correction.
use_when: A holomorphic coordinate is specified up to phase in the bulk and framed at punctures.
kind: rigidity
field: Complex geometry and string theory
status: proved
checked: CHECKED the two jet transformations, orientation and extra winding by hand.
source: https://arxiv.org/pdf/2612.39804v1 §§3.1–3.4 (3.1)–(3.30)
found: 2026-12-26
---

## Statement

PROVED. Let $\Sigma$ be a compact genus $g$ Riemann surface with $n$ disjoint open coordinate discs excised, with smooth circles oriented as $\partial\Sigma$. At each remaining $u$ take a smoothly varying holomorphic germ $h(w)=u+a w+bw^2/2+\cdots$, $a\ne0$, defined up to rotating $w$. Set
$$A=\frac{b}{2a^2}du-\overline{\frac{b}{2a^2}du}.$$
Fix phases at the boundary so the resulting tangent directions $a\partial_u$ are homotopic there to the outward frame. Then
$$-\frac{1}{2\pi i}\left(\int_\Sigma dA+\int_{\partial\Sigma}(i\,d\arg a-A)\right)=2g-2+n.$$

## Why it works

CHECKED. A chart change $f$ sends $(a,b)$ to $(f'a,f''a^2+f'b)$, adding $i\,d\arg f'$ to both connection and phase form. Input rotation leaves $b/a^2$ fixed. Changing the connection adds a global one-form whose two integrals cancel by Stokes. CITED relative Chern–Euler identification for the tangent bundle with outward frame gives $\chi(\Sigma)$ before the minus sign. In plumbing the boundary derivative divided by the inward radial direction of the removed disc is constant, hence of zero winding.

## Limits

CHECKED. Adding total oriented winding $j$ to the boundary phase subtracts $j$ from the displayed answer. The relation of the two forms to string amplitudes uses additional physics in §2, not checked here.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. No direct use. A four-torus with no insertion circles supplies neither the two-dimensional Euler pairing nor a quantitative suppression factor.

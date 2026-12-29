---
name: Leaving slack in a Jacobi operator for a moving cut
does: Use a subcritical normal speed to keep a barrier strict and retain a positive bending term in renormalized volume growth.
use_when: A critical Jacobi field has no strict sign and the boundary correction costs one curvature term.
kind: comparison
field: Hyperbolic geometry
status: proved
checked: CHECKED by Codex by hand for the operator comparison and gain after the Schwarzian estimate. Analytic hypotheses separated.
source: https://doi.org/10.5281/zenodo.25657141 §3.1–3.2, pp. 8–10, (3.1)–(3.5)
found: 2026-12-26
---

## Statement

PROVED smooth-family form. Work in an oriented hyperbolic three-manifold, with flat coordinate \(x+i\theta\), θ of period \(2\pi\), near a single conformal boundary circle. Let Γ be a connected two-sided embedded stable minimal surface, smooth to infinity, with this sole end at \(x=x_0\), compact closure there and no cusps. Use geodesic defining function r for the flat metric, principal curvatures \(\pm\lambda\), and induced metric \(e^{2u}g_H\) relative to its complete curvature −1 metric. For \(1\le b<2,\ \sigma\ge0\) and smooth bounded positive ω equal to \(r^4\) near infinity use the positive solution
\(\Delta N=(2-b\lambda^2+\sigma\omega)N,\ rN\to1\).
For a smooth outward variation with that initial speed and circles \(x=x_0+t\), graph with no quadratic r term, F the constant part of twice the volume after removing the boundary area divergence,
\[
 F'(0)+c_\Gamma\ge(b-1)\int_\Gamma\lambda^2 N\,dA
 -\sigma\int_\Gamma \omega(1+|u|)N\,dA,
\]
where \(c_\Gamma=\pi\) for a disc and zero otherwise. Other boundaries are fixed.

## Why it works

CHECKED. The operator with σ=0 is a convex combination of \(-\Delta+2\) and the nonnegative stability operator, with respective weights \(1-b/2,b/2\). Retain \(1<b<2\), then add the positive σω for strictness at flat points. PROVED. Integrating the speed equation gives \(F'=\int\Re S+\int(b\lambda^2-\sigma\omega)N\), S the Schwarzian derivative of the developing map in the boundary coordinate. Green’s identity against u and a Hill operator test bound \(-\int\Re S\) by \(c_\Gamma+\int(\lambda^2+\sigma\omega|u|)N\). Subtraction leaves precisely b−1. For the disc the two antiperiodic tests are sine and cosine at half frequency. For a funnel use the positive Floquet solution and the constant test.

## Limits

CITED elliptic boundary regularity. I did not verify the expansion theory, existence of minimizing sets or rigidity. To handle nonsmooth motion the paper compares with smallest minimizers first and only then lets σ decrease to zero. A generic stationary cut need not support that comparison. Minimality of the cut matters.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct transfer to the Wilson pressure. A proposed analogue needs a stable geometric operator and a boundary variation with a smaller coefficient than that allowed by stability. Without both, tuning the coefficient cannot help.
- Annular action bound of Colafranceschi, Marolf and Wang (2026-12-26). PROVED in the source with a minimal cut. The unrestricted boundary term is a separate obstruction.

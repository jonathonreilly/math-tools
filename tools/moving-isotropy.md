---
name: Differentiate moving isotropy to obtain formal translations
does: Convert an invertible infinitesimal stabilizer into formal symmetries taking arbitrary tangent values.
use_when: A linear symmetry system is coherent along smooth curves but its full solution family need not have a smooth choice.
kind: construction
field: Formal geometry and dynamical systems
status: proved
checked: CHECKED by Codex by the fixed-coordinate derivative and a finite-row linear extension argument. Constancy of the projection ranks in the dynamical setting was not reproved.
source: [Full projections and transitivity](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entropy-equality-and-local-symmetry-in-negative-curvature-September-23-2026/build/sections/04-symmetries.tex#L289-L444)
found: 2026-12-22
---

## Statement

PROVED · A finite-order version of the paper's device. Consider a linear homogeneous formal differential system of order at most $s$ in unknown $p$ at $a=0$, with smooth coefficient jets along curves $a(t)$ through zero. Assume their moving expansions $C_t(z)$ obey $\partial_t C_t=a'(t)\cdot\partial_z C_t$ coefficientwise. Let $Y_p$ be a linear differential vector expression of order at most $s$ with the same coherence. Suppose the curve velocities span the tangent space. At zero let a formal solution $H$ have $Y_H(0)=0$ and invertible $dY_H(0)$. Along each curve and for every $r\ge0$ assume that its $(r+s+1)$-jet extends smoothly as jets of solutions with $Y_{p_t}(a(t))=0$. Then the values $Y_p(0)$ of formal solutions fill the tangent space.

## Why it works

Represent each finite jet in $z=x-a(t)$ and differentiate with $x$ fixed, so $\mathcal D=\partial_t-a'\cdot\partial_z$. This kills the background coefficients. Differentiating equations through order $r+1$ gives a solution through order $r$. The moving zero gives $Y_{\mathcal D p_t}(0)=-dY_H(0)a'(0)$ at $t=0$. Linear combinations realize any prescribed value through every finite order.

CHECKED · Regard all equations including the prescribed value as finite rows on the space of jet coefficients. Any dependence among rows is finite and has the same dependence among right sides by finite solvability. Map each row to its right side and extend this functional from the span to the space of finitely supported rows. Its coordinate values solve the full system.

## Limits

Smooth extension is needed only in the projected spaces of extendible jets. Constant rank of the equations at one truncation does not prove that higher orders extend. A nonlinear system loses the last linear argument. This constructs no convergent flow.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. Gauge generators that vanish at a configuration act along orbit directions. Check their common kernel on gauge-invariant transverse coordinates before attempting transitivity.

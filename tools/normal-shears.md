---
name: Three transverse shears for a change of sheet area
does: Realize positive diagonal planar maps on separated sheets with exact normal compensation and zero self-advection.
use_when: The image has a different area and the governing equation forbids compression of volume.
kind: construction
field: Incompressible dynamics
status: proved
checked: Codex checked the shear product off the sheet, correction supports and the two pass counts.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Geometric-Programs-for-Solenoidal-Forcing-September-27-2026/manuscript.pdf §§8.1 and 8.4, area-changing maps in sequential and simultaneous stages
found: 2026-12-26
---

## Statement

**PROVED** For two finite lists of positive-size closed rational axis rectangles \(P_i,Q_i\subset[2,3]^2\), separated within each list, let \(F_i\) be the positive diagonal affine maps onto the partners. On the side-ten three-torus a smooth one-periodic, mean-zero, divergence-free velocity, vanishing near integer times, realizes \((x,2)\mapsto(F_i(x),2)\) on every source sheet. Its self-advection vanishes. For computable \(\nu>0\) the mean-zero solenoidal residual force is effective.

## Why it works

**CHECKED** At a processing center with horizontal offset \(r\) and vertical offset \(z\), use
\[
 z\gets z+\kappa r,\quad r\gets r+(\lambda-1)z/\kappa,\quad
 z\gets z-\kappa r/\lambda.
\]
For \(\lambda,\kappa>0\) the result is \((\lambda r+(\lambda-1)z_{\rm old}/\kappa,z_{\rm old}/\lambda)\) in the original variables. Repeat for the other axis. Each pulse is independent of the coordinate it moves.

Use \(\kappa=1\). Lift to height 5, shift by \((4,0)\), lower to 2, one source at a time. Once all are stored, lift each, translate its center to \((5,6)\), use the six shears, translate to target, lower. This takes \(13N\) pulses. Resting sheets have \(y\in[2,3],z=2\). Correct vertical footprint masks by subtracting a copy shifted by 4 in \(y\), horizontal height masks by a shift of 3 in \(z\). Use odd localized linear factors for processing, with plateaus covering offsets through \(1/2\). Narrow collars keep every correction off resting sheets. All translations and partial scalings stay within the indicated chart.

## Limits

There is transverse shear off the sheet. For a full diagonal map on a neighborhood use the curl construction in [normal compensation](normal-compensation.md). **PROVED** With separated private heights and a common narrow strip for compensation, contract to small squares inside sources, translate at height, expand inside targets. This uses \(1+6+1+6+1=15\) simultaneous stages. I did not audit all symbolic variants.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use seen. An auxiliary Haar coordinate cannot support a global constant reciprocal compression of a whole compact fiber. Check fiber volume before considering any such lift.

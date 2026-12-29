---
name: Ordering triple minima at a four-branch crossing
does: Predict which triples can minimize on each side of a parameter change from branch derivatives.
use_when: Several locally stable fits coincide and a pairwise loss crossing might be hidden below the envelope.
kind: comparison
field: Interferometric inverse problems
status: proved
checked: Codex checked the implicit-function argument and sign orientation by hand. Numerical branches and global optimality not checked.
source: https://doi.org/10.5281/zenodo.25654985 Appendix C.1–C.2 p. 22 and §§3.4–3.5 p. 8
found: 2026-12-26
---

## Statement

PROVED locally. Four $C^1$ losses $q_i(x,y,\lambda)$ coincide at $z_0$. Put $g_i=\nabla_{x,y}q_i(z_0)$, $h_i=\partial_\lambda q_i(z_0)$. Suppose no three $g_i$ are collinear and the three differences against the fourth loss have full derivative rank three. Choose a nonzero affine dependence $\sum c_i=\sum c_i g_i=0$ and orient it so $H=\sum c_i h_i>0$.

Along the nearby equality curve of the triple omitting $i$, parameterized by $\lambda$, the omitted loss minus the common loss has derivative $H/c_i$ at $z_0$. Thus just above the crossing the minimizing triples among the four omit a positive $c_i$, and just below they omit a negative one.

## Why it works

CHECKED. The two differences inside any triple have independent planar gradients. Implicit differentiation is valid. Multiply all branch derivatives by $c_i$ and sum. The planar motion cancels, as does the common derivative, leaving only the omitted discrepancy. Full rank excludes $H=0$. For constrained fits with $C^2$ loss, fixed linear constraints independent of the parameters, independent active normals, strict complementarity and positive tangent Hessian, the bordered stationarity system is invertible. The loss derivative is the explicit parameter derivative since fitted motion is tangent.

## Limits

A fifth lower branch hides the crossing. Changing active sets or collinear gradients require another analysis. The paper's four-way fit is numerical and its simulated omitted-harmonic bias persists even away from crossings.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, use only as a diagnostic if four optimized trial bounds exchange order under a coupling and two tunings. A singular gradient test or a better fifth bound invalidates that interpretation. No spectral conclusion.

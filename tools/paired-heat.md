---
name: Scalar heat comparison for paired metric minimizers
does: Dominate the separation after a nonlinear implicit step by a scalar heat resolvent.
use_when: A joint inward variation controls the sum of two energies even when neither energy has a usable scalar formula.
kind: comparison
field: Metric analysis and arithmetic geometry
status: proved
checked: Codex derived the finite graph distance version by first variation. Continuum relaxation and the source transport construction were not replayed.
source: "[Symmetric comparison](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex#L5374-L5407) · [Heat inequality for squared distance](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex#L6778-L6841)"
found: 2026-12-26
---

## Statement

PROVED in the paper for its oriented energy. On identified oriented disks with the same local target, squared distance between its two flows satisfies $(\partial_t-\Delta)d^2\le0$ distributionally. Here is a self-contained one-step version isolating the needed variation.

CHECKED. Take fields on a finite graph with symmetric weights $w_{ij}\ge0$, values in one CAT(0) space. Write $\Delta u_i=\sum_jw_{ij}(u_j-u_i)$ and $E(u)=\tfrac12\sum_{i<j}w_{ij}(u_i-u_j)^2$. For $\tau>0$ let $x,y$ minimize their respective energies plus $\sum_i d(x_i,x_i^0)^2/(2\tau)$ and its $y$ analogue. Put $u_i=d(x_i,y_i)$ and $u_i^0=d(x_i^0,y_i^0)$. Suppose moving both endpoints toward each other by fractions $0\le r_i\le1/2$ gives admissible competitors whose **combined** energy change before penalties is at most
$$\tfrac12[E((1-2r)u)-E(u)].$$
Then $(I-\tau\Delta)u\le u^0$ entrywise. In particular $u\le(I-\tau\Delta)^{-1}u^0$. A sufficient extra term $-\sum_i \kappa_i r_i u_i^2$ on the assumed right side, $\kappa_i\ge0$, adds $\tau\operatorname{diag}\kappa$ on the left.

## Why it works

CHECKED. Vary a single vertex by $r$. Quadratic convexity on the two geodesics and the CAT(0) quadrilateral inequality bound the change of the two squared penalties before scaling by $2ru_i u_i^0-2r(1-r)u_i^2$. The energy upper bound has linear term $r u_i\Delta u_i$. Optimality makes their sum after scaling nonnegative. Divide by $ru_i$ and let $r$ decrease to zero. At $u_i=0$ the inequality is automatic. The minimum principle makes the inverse positive. The paper obtains the joint comparison from harmonic domination of distance and inward normal variation. Its continuum time argument tests the squared distance to avoid dividing at zeros.

## Limits

A CAT(0) target alone says nothing about the joint energy assumption. Even scalar heat preserves the constant mode. Periodic data without a strictly controlling term cannot supply a uniform gap this way.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, worth a test on block response energies in a convex metric space of positive operators. First derive the joint inequality at one noncommuting pair and look for the extra term on physical modes. Identity or commuting data can saturate the scalar bound. Require physical-scale control of the lowest eigenvalue of $-\Delta+\operatorname{diag}\kappa$ and a bridge to the transfer semigroup. Group-valued links themselves do not give a CAT(0) target.
- Harmonic map heat flow (2026-12-26) · ARGUED. Test nonsymmetric local energies whose boundary terms cancel on pairing.

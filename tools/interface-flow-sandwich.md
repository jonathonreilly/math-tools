---
name: Two-sided bounds from competing minimum-energy flows
does: Bound a coupled quadratic interface cost using the separate minimizers and one zero-flux comparison.
use_when: Two domains prefer different distributions of the same conserved current.
kind: comparison
field: Potential theory
status: conditional
checked: Codex derived both bounds by square completion and minimization
source: https://hexagonmath.org/2612.07480v1 Question 11, right page, Maxwell cylinder end correction
found: 2026-12-26
---

## Statement

**ARGUED** The booklet sketches this for a cylindrical conductor opening into a half-space. **CHECKED** Abstract version. Let admissible unit flows form an affine space \(U+V\), and \(D\in U+V\). Let \(C,H\) be nonnegative quadratic forms on the zero-total-flow space \(V\), \(C\ge H\). Suppose the two domain costs at \(J\) are \(C(J-U)\) and \(h+H(J-D)\). Put \(b=C(D-U)>0,\ k=H(D-U)>0\). For \(s>0\),
\[
 \frac{k}{1+s}\le \inf_{J\in U+V}\{C(J-U)/s+H(J-D)\}
 \le\frac{k}{1+ks/b}.
\]
Add \(h\) for the full cost.

## Why it works

**CHECKED** Replace \(C\) by \(H\) and complete the square around \(U+s(D-U)/(1+s)\). Conversely set \(J=U+x(D-U)\) and minimize \(bx^2/s+k(1-x)^2\) at \(x=ks/(b+ks)\). Equality holds throughout for \(C=H\).

**ARGUED** For the source's unit disk, \(U=1/\pi,\ D=1/(2\pi\sqrt{1-r^2})\). A zero-net flow in an insulated wire can be reflected and extended by zero into the exterior, giving the form comparison by minimality. The unit-flow restriction is needed to remove the uniform infinite-wire background.

## Limits

Verify the finite-energy extension and matching normal boundary condition in the application. I did not audit its Bessel series, numerical constants or conjectured spectral support.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). A linearized seam energy might satisfy this comparison. Quadratic minimization alone misses fluctuation determinants and survives in the abelian theory. Fails as a gap argument.
- **ARGUED** Maxwell's flanged-cylinder end correction. The sketch gives bounds, leaving the exact dependence on the resistivity ratio unresolved.

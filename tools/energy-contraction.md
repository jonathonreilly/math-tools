---
name: Additive then multiplicative cutoff contraction
does: Upgrade an exponential bound to a uniform normalized estimate by changing how far each contraction enlarges the cutoff.
use_when: A rough estimate uses a fixed extra energy window and a sharp estimate requires a fixed multiple of the window.
kind: multiscale
field: Vertex operator algebras
status: proved
checked: Codex checked the two iterations, the constrained column exponent and the obstruction to using only the second step.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Strongly-rational-unitary-vertex-operator-algebras-and-conformal-nets-September-25-2026/paper.pdf §§3.1–3.5, especially the two bounds in §3.5
found: 2026-12-22
---

## Statement

**PROVED** mechanism in the energy estimates. **CHECKED** sequence form. For integers \(N\ge1\) suppose \(1\le B_N\le e^{a(1+N)}\), \(1\le X_N\le C(1+N)^b B_{kN+c}^d\), and
\[
 B_N\le C(1+N)^p B_{N+c}^{\rho},\qquad
 X_N\le C X_{kN}^{\sigma}
\]
for fixed \(a,b,d,p\ge0,\ C\ge1,\ 0<\rho,\sigma<1\), integers \(k\ge1,c\ge0\). Then \(B_N=O((1+N)^{p/(1-\rho)})\) and \(X_N\le C^{1/(1-\sigma)}\).

In the paper the target is \(\|a[m]\xi\|\le C_a(1+|m|)^{p_a}\|(1+L_0)^{d_a-1}\xi\|\) for finite-energy vectors of a grading-restricted unitary module over a simple unitary strongly rational vertex operator algebra. Here \(a\) is quasi-primary of weight \(d_a\ge2\) with \((-1)^{d_a}\Theta a=a\) for the conjugation \(\Theta\), and the physical mode \(a[m]\) lowers energy by \(m\).

## Why it works

**CHECKED.** In logs the first iteration leaves \(\rho^j\log B_{N+jc}\to0\). Bound \(1+N+jc\le(1+N)(1+jc)\) and sum the geometric series. Now \(X\) is polynomial, so \(\sigma^j\log X_{k^jN}=O(\sigma^j(1+\log N+j\log k))\to0\). This second step removes the power entirely.

**PROVED** source of the strict exponents. For finitely many generating fields of weights at most \(D\), take roots by generator weight. The span of products \(u_{(-2)}v\) saves one unit of generator weight in the normal product expansion. For the second estimate normalize each column of nonnegative modes by \(N^{d_a-1/2}\), and each zero mode of weight at least two by \(N^{d_a-1}\). A mixed zero-mode term with \(p',q'\ge1\) left and right labels has at most \(O(N^{q'-1})\) completions per left path and \(O(N^{p'-1})\) per right path. Cauchy–Schwarz with the two column square bounds of orders \(N^{2D_L-p'}\), \(N^{2D_R-q'}\) gives \(N^{D_L+D_R-1}\), before derivative factors. Subtracting the zero-index commutator removes the highest-weight term. Möbius transport controls the zero mode without a new energy power. The positive square then costs at most \(2d_a-1\) generator units, giving contraction exponent at most \(1-1/(2D)\).

## Limits

**CHECKED.** If \(k\sigma\ge1\), \(X_N=e^N\) satisfies the second inequality alone with \(C=1\). The first bound is substantive. No independent check of the full vertex algebra filtration, Möbius tail estimate or cited strong-locality criterion.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Try a rough fixed-increment recursion on a field-energy cutoff before a sharper dilation estimate on the same normalized columns. Test the first nonabelian commutator for a strict degree saving that survives renormalization and fails for a photon. If the exponent tends to one with the ultraviolet cutoff, the constant diverges for fixed \(C>1\). This does not by itself control multiplicities.
- **ARGUED · Strong locality of general unitary vertex algebras (2026-12-22), open.** Without finite generation test whether the degree saving can be made uniform over the necessary generators.

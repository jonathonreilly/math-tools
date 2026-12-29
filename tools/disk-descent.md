---
name: Removing a ramified disk cover by radial interpolation
does: Descend a jointly continuous family of trivializations over a power map by interpolating the mismatch on the two edges of a sector.
use_when: There is a common source and exactly matching target domains over every set of roots, but the maps lack deck equivariance.
kind: construction
field: Topological triviality of families
status: proved
checked: CHECKED by Codex for both seam identities, the parameter-zero limit and preservation of the marked function.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/13-lifting.tex#L165-L222 (§9, removal of a finite disk base change)
found: 2026-12-26
---

## Statement

**PROVED (topological content).** Over \(t=u^e\), \(e\ge1\) integral, suppose there are homeomorphisms \(H_u:T_0\to T_{u^e}\) between pointed subspaces of a fixed metric space. Assume joint continuity of the maps and of their inverses on the corresponding parameterized domains, \(H_0={\rm id}\), and preservation of basepoints. Suppose \(f_{u^e}H_u=f_0\) for functions \(f_t\) on \(T_t\). Then on a smaller disk there are pointed homeomorphisms \(\phi_t:T_0\to T_t\) with the same joint continuity, \(\phi_0={\rm id}\) and \(f_t\phi_t=f_0\). This includes the fixed-ball tubes of [tube-transport](tube-transport.md).

## Why it works

**PROVED.** Write \(\zeta=e^{2\pi i/e}\). For real \(s\ge0\) the mismatch \(J_s=H_{\zeta s}^{-1}H_s\) is an automorphism of the pointed source preserving \(f_0\), with \(J_0={\rm id}\). For \(t=r^e e^{i\theta},\ 0\le\theta\le2\pi\), put
\[
  \phi_t=H_{r e^{i\theta/e}}J_{r\theta/(2\pi)} .
\]

**CHECKED.** At angle zero the value is \(H_r\). At \(2\pi\) it is \(H_{\zeta r}J_r=H_r\). The inverse order gives \(J_r^{-1}H_{\zeta r}^{-1}=H_r^{-1}\). Both parameters in the composition tend to zero uniformly in angle, so the joint continuity hypotheses give continuity at zero even for moving points. The correction acts on the source, hence preserves the function value before applying the selected branch.

## Limits

**CHECKED.** Equality of the target domains at different roots is essential to define \(J_s\) on the whole source. A collection of unrelated germ representatives may not provide it. The construction is continuous and supplies no holomorphic or differentiable dependence across the seam. I did not check possible higher-dimensional base analogues.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A transition between gauge choices could be corrected this way only with compatible domains, and the construction gives no control of the kinetic term.
- **PROVED · Surface equisingularity (2026-12-26).** Worked for the original disk after a simultaneous resolution over a ramified cover.

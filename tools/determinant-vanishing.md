---
name: Eventual vanishing by column replacement
does: Infinitely many vector-bundle twists with sections force an effective positive line power on finite divisorial support.
use_when: The twists vary but the ambient bundle is fixed and the determinants can only vanish on finitely many primes.
kind: rigidity
field: Compact Kähler geometry
status: proved
checked: CHECKED by Codex for the fixed-column reduction, finite-support variant and necessity of a support condition.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/completion.tex#L11-L78 (Finite divisorial support and eventual vanishing) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/completion.tex#L96-L181 (Extension from a nonempty reduced boundary)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(M\) be a connected smooth compact Kähler manifold of algebraic dimension and irregularity zero, i.e. only constant meromorphic functions and \(H^1(\mathcal O_M)=0\). Let \(L\) be a rational holomorphic line with no nonzero holomorphic section in any positive integral power clearing its denominator. For every fixed holomorphic vector bundle \(E\),
\[
  H^0(M,E\otimes\mathcal O_M(mL))=0
\]
for all large multiples \(m\) of that denominator.

**CHECKED.** The determinant step only needs a smooth connected compact complex manifold and a fixed finite set supporting the effective determinant divisors constructed below. Finitely many primes on the entire space suffice.

## Why it works

**PROVED.** A rational dependence among distinct prime classes would, after clearing denominators and torsion, give a nonzero integral divisor with trivial first Chern class. The exponential sequence trivializes its line. The resulting meromorphic function cannot be constant. Thus the rational classes are independent and there are at most \(b_2(M)\) primes.

Take a generically independent family of maps \(-m_iL\to E\) of largest possible size and saturate its span to \(H\). All later maps land in \(H\) since the quotient is torsion-free. Each nonzero map replaces at least one column while keeping the wedge nonzero. Retain infinitely many increasing indices replacing the same column \(j\). Their wedge divisors lie in
\[
  \det H+(c+m)L,\qquad c=\sum_{i\ne j}m_i .
\]
Use the double dual for the determinant. Pass successively to a nondecreasing subsequence in each of the finitely many nonnegative integer coordinates of the divisors. Subtract two in increasing order. The fixed determinant and \(cL\) cancel. Even equality of the divisors gives a section, now of a trivial positive power.

## Limits

**CHECKED.** On an elliptic curve a nontorsion degree-zero \(L\) has no positive power with a section, while a fixed degree-one \(E\) has a section after every twist by \(mL\), by Riemann–Roch. The possible point divisors escape every finite set. Numerical equality also cannot replace equality of the determinant lines. No effective last index follows. I did not verify the analytic vanishing and higher direct image inputs to the subsequent boundary lift.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. A sequence of supports on fresh lattice sites can have coefficient vectors \(e_i\) with no comparable pair. A fixed bound on the size of each support would still allow this.
- **ARGUED · Kähler nonvanishing (2026-12-26).** Try extracting the sections of fixed differential bundles supplied by a cohomology calculation. First check whether the actual determinants, including the exceptional part, stay on fixed support. Open beyond that case.

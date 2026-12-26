---
name: Section-order propagation along generic chains
does: Bound the degree of a generic chain leaf by the cost of a single marked step and leaf dimension.
use_when: Low-degree curves have large multiplicity or do not by themselves fill the variety.
kind: local-to-global
field: Algebraic geometry
status: proved
checked: CHECKED by Codex for the integer loss, conormal test and volume exponent
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-effective-log-Iitaka-fibrations-for-fourfolds-September-26-2026/build/sections/chains.tex#L45-L191 (generic movements and quotient) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-effective-log-Iitaka-fibrations-for-fourfolds-September-26-2026/build/sections/chains.tex#L238-L436 (order and degree) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Pluricanonical-Iitaka-Fibrations-October-3-2026/build/sections/scalar.tex#L377-L435 (reuse in arbitrary dimension)
found: 2026-12-26
---

## Statement

**PROVED.** On an integral projective complex variety \(V\) take finitely many (at least one) integral parameter spaces \(S\) with dominant mark \(u:S\to V\), and families of subvarieties \(C_b\ni u(b)\) with positive-dimensional geometrically integral generic member. Use generic transitions from a mark by taking a generic parameter on a geometric component over it and a fresh generic endpoint on its member. For a big nef semiample rational Cartier \(P\), assume each geometric generic marked member either

- is smooth at the mark and all nonzero sections of divisible \(kP|_{C_b}\) on a resolution isomorphic there have order \(\le kB\), or
- is a curve with \(P\cdot C_b\le B\operatorname{mult}_{u(b)}C_b\).

Here \(B\ge0\) is common. The paper constructs a rational quotient with geometrically integral generic leaf closure \(H\) of dimension \(e>0\), preserving the name of the leaf along transitions. On a resolution of \(H\), the supremum of normalized orders of its complete section spaces at a very general point is \(\le eB\), hence \(P^e\cdot H\le(eB)^e\).

## Why it works

**PROVED.** The generic chain lemma supplies a path of length \(h\le e\) reaching a generic point of the leaf even over the initial point field. If a section vanishes to order \(m_0>hkB\), choose its coefficients rationally in the initial mark from a jet kernel. At step \(j\) vary the whole path so far, including that first mark, keeping the leaf and the test variable fixed. Parameter derivatives of length \(<m_j-\lfloor kB\rfloor\) still have order \(>kB\) at the moving mark and vanish on the member. On a singular curve use the sum of the orders of its maximal ideal on the normalized branches, equal to its multiplicity.

Since the incidence dominates the test variety, parameter derivations detect its entire conormal at the generic point. In characteristic zero a nonzero initial form of degree \(a\) is detected by some \(a\)-fold derivative. Thus the same section has order at least \(m_{j+1}=m_j-\lfloor kB\rfloor\) at the next mark. A positive order at the final independent generic point is impossible.

## Limits

**CHECKED.** Integer rounding leaves \(m_h\ge m_0-h\lfloor kB\rfloor>0\). The Hilbert polynomial has leading coefficient \(P^e\cdot H/e!\) whereas killing all terms below order \(l\) costs at most \(\binom{e+l-1}e\). Comparing yields the stated power. A derivative in a frozen family need not detect all normal directions. Ordinary derivatives of a \(p\)-th power fail the argument in characteristic \(p\). I did not independently verify the entire generic quotient construction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** Failed as a fixed-link propagation argument. Each bounded link update adds only bounded dimension to the reachable set, while the dimension to be covered grows with volume. The per-step loss is then not uniform.
- **PROVED · Effective Iitaka problem (2026-12-26).** Turns bounded marked costs on diagonal covers into degree bounds on compatible leaves.

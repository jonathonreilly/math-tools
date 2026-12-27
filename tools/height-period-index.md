---
name: Measuring a height regulator and an integral index with the same paths
does: Package periods and heights in one determinant and cancel all lift multipliers against its strict integral lattice.
use_when: An archimedean period formula has unknown rational scaling and the same paths define local cohomology classes.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: Codex checked the bounded-lift rescaling, triangular determinant, strict lattice signs and cancellation of the two powers of two by hand. Descent and local comparison are unverified inputs.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L1943-L2042 (Synthetic III, §§2.1–2.2, 4.3 and 5, especially lines 899–946, 1065–1101 and 2248–2286)
found: 2026-12-27
---

## Statement

**PROVED** in Synthetic III. Let \(A/\mathbb Q\) have dimension \(g\), rational rank \(r\), dual \(A^\vee\), finite Tate–Shafarevich groups for both, and free bases \(P_j,Q_i\) modulo torsion on \(A,A^\vee\). Write \(t_B=\#B(\mathbb Q)_{\rm tors}\), \(c_\infty=\#\pi_0 A(\mathbb R)\), \(\Omega\) for the Néron volume of all components, \(R=|\det(\langle P_j,Q_i\rangle)|\) for the Poincaré height regulator. Form the extension \(G\) by \(r\) split multiplicative groups from the rigidified degree-zero lines for \(mQ_i\). Take \(m>0\) even killing every fractional local log-norm character described below. Lift each \(P_j\) with finite-place norms one.

In a lifted Néron Lie basis and torus logarithm coordinates take the \(g\) periods projecting to a basis of the real identity-component period lattice and paths from zero to twice each lifted point. Write \(P_G\) for the column matrix. At each \(\ell\) the corresponding Kummer cocycles, retaining the primitive at infinity, give the basis for the rational strict Selmer determinant. Use the inverse determinant convention, odd degrees positive. If \(\ell^{\beta_\ell}\) takes their wedge to a generator of the integral lattice up to a unit, then
\[
 |\det P_G|=(2m)^r\Omega R/c_\infty,\qquad
 \prod_\ell\ell^{\beta_\ell}=\frac{c_\infty}{(2m)^r}
\frac{\#\operatorname{Sha}(A/\mathbb Q)}{t_A t_{A^\vee}}.
\]
Here \(\operatorname{Sha}\) denotes the kernel of localization on first Galois cohomology. The strict complex uses bounded-point Kummer conditions at finite places and the fiber of restriction at infinity. Its rational cohomology is in degree one. Empty determinants are one.

## Why it works

**CHECKED.** Before multiplying by \(m\), a local lift has \(\log\|u\|_p/\log p\bmod\mathbb Z\) independent of the lift. This continuous character has finite image by profiniteness and vanishes at good places. After killing the denominators, multiply each rational vector by \(\prod p^{\log\|u\|_p/\log p}\). All finite heights vanish. At infinity log norms are a determinant-one row shear. They vanish on loops and give \(-2m\langle P_j,Q_i\rangle\) on the doubled paths. The upper-right block never enters the determinant.

A loop coboundary subtracted globally leaves the negative loop as a real primitive. Omitting this datum loses the period columns. With the paper's descent input, \(c_{\infty,G}=2^r c_\infty\), the torus has \(2^r\) rational signs and the doubled free columns have index \(2^r\). The dual lattice contributes \(m^r\). The same image in the real component group divides both integral indices and cancels. Multiplication gives the formula.

## Limits

**CITED** Bloch's extension interpretation, earlier finiteness and duality. Synthetic II enters the later comparison to arithmetic sections. This product still omits finite component factors. For punctures containing infinity, 2 and every bad prime, §5 additionally multiplies by \(\prod_{p\in S_f} c_p L_p(A,1)^{-1}(1-p^{-1})^r\), with \(c_p\) the rational component count. This is a volume calculation. Analytic identification requires IV and the sign requires general BSD.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), no direct use.** A common integral lattice of path marks and a matching height pairing are absent.
- **ARGUED · Equivariant Tamagawa number conjecture, open.** Before projecting to characters, test whether the mark lattice remains saturated at primes dividing the group order. Complex determinants alone cannot answer that.

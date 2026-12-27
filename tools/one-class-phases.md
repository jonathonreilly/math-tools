---
name: Recovering characteristic polynomials from one congruence class of powers
does: Separate exterior degrees by absolute value and recover twisted ratios from a single labeled determinant on a dense set.
use_when: Products obscure the eigenvalues but a return progression preserves the observation class and each exterior degree has its own absolute scale.
kind: rigidity
field: Arithmetic geometry and spectral recovery
status: proved
checked: Codex checked the progression, collisions within degrees, passage to generator powers and the orbit sign argument. Semisimplicity and the arithmetic example's integral upgrade are inputs.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/build/main.tex#L10012-L10076 (Artin twists, §18, recovery of relative phases from a single Frobenius class)
found: 2026-12-27
---

## Statement

**PROVED** in the Frobenius setting. **CHECKED** algebraic step. For two finite lists of nonzero complex eigenvalues \(\alpha_i,\beta_j\) of a common absolute value \(q>0,\ q\ne1\), suppose for an integer \(h\ge1\)
\[
 \prod_i(1-\alpha_i^{1+hn})=\prod_j(1-\beta_j^{1+hn})\quad(n\ge0).
\]
Then the lists are identical with multiplicity.

**PROVED** for a finite Galois extension \(F/K\) of number fields with group \(G\). Fix a class \(C\) of elements of order \(d\). For two abelian varieties over \(K\), equality of the counts at all but finitely many common good places of geometric Frobenius class \(C\), indexed by place, implies equality of the full twisted Euler products for every virtual character \(\tau\) of \(G\) supported on \(\bigcup_{(a,d)=1}C^a\). Virtual means a difference of ordinary characters. In a cyclic extension of prime degree, one nonidentity class therefore determines all ratios of the leading coefficients of the character twists, including their phases, whenever the leading germs exist.

## Why it works

**CHECKED.** Expand the product over subsets. A subset with product \(\xi\) contributes \((-1)^k\xi(\xi^h)^n\) at size \(k\). Group equal bases first. A Vandermonde matrix separates distinct bases, and each base has modulus \(q^{kh}\), so collisions stay inside one degree. Summing the coefficients there recovers the elementary symmetric functions by taking \(n=0\) in that group of terms. Thus the polynomials with constant coefficient one coincide. The top coefficient cannot vanish.

**CITED** Chebotarev density and continuity first give equality of determinants on the full preimage of \(C\) in the absolute Galois group. Now apply the calculation at each good Frobenius with \(h=|G|\), using purity of weight one. Density again gives characteristic polynomials on the entire preimage. For \(g\) over \(C^a\), choose a profinite unit \(u\) with \(au\equiv1\bmod d\). Then \(g^u\) lies over \(C\), and \(g\) is a limit of its integer powers. Thus the traces agree at \(g\). Multiplication by \(\tau\) now gives equality everywhere. Faltings semisimplicity over \(F\), finite averaging and characteristic-zero character theory give equality of virtual representations. This recovers bad factors too by varying the auxiliary prime. The central meromorphic germs use the paper's earlier projected comparison, based on Synthetic III–IV and general BSD. Uniqueness of the Euler data does not need that step.

## Limits

The powers were obtained from continuity, not from point counts over residue extensions at one place. This is uniqueness, with no finite reconstruction error bound. If \(q=1\), any list containing one masks all the remaining terms. With general \(G\), character differences need not have the required support. An absolute common factor is invisible to a quotient.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), failed on a generic transfer.** Sampling winding powers could isolate degree contributions if exterior bands were disjoint. The first test is whether one excitation energy equals the sum of two others. A spectrum containing \(E,2E,3E\) already mixes degrees one and two. Thermal eigenvalues do not share a common modulus.
- **ARGUED · Strong multiplicity one from restricted prime sets, open.** Check for purity, a compatible Galois representation and a twist supported on the accessible classes before inferring uniqueness. In the paper's cyclic example an omitted constituent in every twisting orbit strengthens the conclusion. The virtual difference is constant on each orbit, hence nonnegative by the omitted member and zero by total dimension.

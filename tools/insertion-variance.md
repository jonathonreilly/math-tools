---
name: Marginal drift from normalized finite insertions
does: Two local charges and one covariance determine the sign and size of a fourth-order variance increment.
use_when: The linearized disorder variance is neutral and direct estimates discard a denominator cancellation.
kind: multiscale
field: Random critical systems
status: proved
checked: CHECKED by Codex — two-sign calculation in parity coordinates, unordered pair factor, shell scaling and exponent ratio. The full coefficient transport and marked moment bounds are unverified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Logarithmic-Relative-Fluctuations-in-the-Weakly-Disordered-Planar-Ising-Model-October-5-2026/build/sections/coefficients.tex#L219-L393 §6, covariance and marked increments | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quenched-SLE3-Universality-for-the-Weak-Random-Bond-Ising-Model-October-5-2026/build/sections/variance.tex#L26-L265 §5, variance coordinate and shell | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quenched-SLE3-limits-for-general-weak-random-bond-Ising-models-October-5-2026/build/sections/scale.tex#L206-L236 §2, imported estimates
found: 2026-12-22
---

## Statement

**PROVED.** Let \(\mu\) be a probability law, \(e_i,e_k\) centered bounded real insertions and \(\ell\) a linear functional on their product span including 1 with \(\ell(1)=0,\ell(e_i)=\ell(e_k)=1\). Set \(A=\ell(e_i e_k)\), \(C=\mu(e_i e_k)\). For independent fair signs \(\eta_i,\eta_k\) put \(t_j=\lambda\eta_j\), \(U=(1+t_i e_i)(1+t_k e_k)\). The degree-four coefficient of \(\operatorname{Var}_\eta(\ell(U)/\mu U)\) is \(A^2-4C\).

**PROVED, conditional summation in row 03.** Suppose the anchored degree-four variance per site at radius \(r\) is a sum over unordered pairs up to \(C_0r\) in \(\mathbb Z^2\), with bounded total one-site term and pair errors \(O(r^{-2}+1/(r(1+|z|)))\) at displacement \(z\). Assume translation-invariant leading data with \(C_z\sim a^2/|z|^2,\ A_z^2=o(|z|^{-2})\) uniformly in direction, \(a>0\). Then the coefficient is \(-4\pi a^2\log r+o(\log r)\). A mark with normalized charge \(1+t_i S_i\), \(S_i^2\sim a^2/(4|i-y|^2)\), gives \(\binom q2(\pi a^2/2)\log r+o(\log r)\) in degree two of its \(q\)-th moment for fixed positive integer \(q\), under the same range and summable errors.

## Why it works

**CHECKED.** Condition on \(\eta_i\eta_k=\pm1\). Only the equal-sign branch has a random linear numerator. Its within-branch contribution is \(2\lambda^2/(1+C\lambda^2)^2\). The between-branch contribution is \(A^2\lambda^4/(1-C^2\lambda^4)^2\). This isolates the negative term. The plane sum of \(|z|^{-2}\) is \(2\pi\log r+O(1)\) by unit-square integration. Halve for unordered pairs, and use \(O(h)\) sites at radius \(h\) to sum the errors. For \(q=2\) the marked-to-drift magnitude ratio is \(1/8\), doubled for two independent marks.

**PROVED.** Row 02 uses an anchored sum of the degree 2, 3 and 4 coefficients of the environmental variance of \(\ell(e^F/\mu e^F)\), \(F=\sum t_i f_i\), with diameter cutoff \(H\). Use ordered occurrence slots divided by \(d!\) including repetitions. The cubic piece \(2\operatorname{Cov}(\ell F,\ell(F^2)/2)\) for \(\mu F=0\) matters without sign symmetry. Remote pairs leave a negative normalization term after local offsets are averaged before applying rotation symmetry. Row 01 imports this step.

## Limits

**CHECKED.** A formal coefficient is insufficient for a flow. One must match it to the transported coordinate and bound higher moments and tails. The product insertion formula uses fair signs. It cannot simply be copied for a skew law. The \(1/4\) exponent in row 03 also uses a tuned inverse-linear variance flow, control of the terminal measure and separation of disorder supports.

## Tried on

- **ARGUED · SU(2) (2026-12-22), untested diagnostic.** Compare normalized one- and two-plaquette insertions before bounding magnitudes. Reject the direct import if the drift appears only after introducing independent signs, or if the surviving coefficient is identical for the abelian reference. The Wilson pressure here has no quenched bond variance.

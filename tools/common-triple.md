---
name: A shared term in two triple convolutions
does: Forces a nonnegative homogeneous discrepancy to vanish without monotonicity under addition.
use_when: Convolution is cheap, translated inputs have linear energy, and a mixed comparison is available only between separated remainders.
kind: rigidity
field: Arithmetic geometry and harmonic analysis
status: proved
checked: CHECKED by hand here, including the count, order of limits, rational independence and subtraction. The arithmetic intersection estimates are inputs.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L17656-L17776 (§27, amplification in the spectral degree proof, mixed inequality at L17533, convolution at L17257)
found: 2026-12-27
---

## Statement

**PROVED in §27. CHECKED abstract version.** Work on a cone of signals closed under addition, translation \(U_t\), nonnegative scaling and convolution, with \((U_s f)*(U_t g)=U_{s+t}(f*g)\). Let \(E\ge Q\ge0\) be finite, homogeneous of degree two, \(Q\) quadratic with symmetric polarization \(Q(u,v)\), and \(E(f*g)\le E(f)E(g)\). Fix three signals \(f_i\) and \(F=f_1*f_2*f_3\).

For each integer \(n\ge1\) require two triples of inputs \(Y_i,Y'_i\) on a sequence of separations tending to infinity. Each energy is at most \(Cn\), with \(C\) independent of \(n\). Their products are \(W=J+M,\ W'=J+M'\) with \(J=(3n(n+1)+1)F\). Require on that sequence
\[
 E(J+M+M')+E(J)
 \le E(W)+E(W')+2Q(M,M')+o_n(1)
\]
where the error tends to zero at fixed \(n\). Then \(E(F)=Q(F)\). More generally an upper error whose positive part after the separation limit is \(o(n^4)\) suffices.

## Why it works

**CHECKED.** Subtract the identical parallelogram expansion for \(Q\). For \(D=E-Q\), discard \(D(J+M+M')\ge0\) and bound each output defect by its energy. Sending separation to infinity first gives
\[
 (3n^2+3n+1)^2 D(F)\le 2C^3 n^3.
\]
This forces zero. Restriction to an individual summand by monotonicity would be unjustified. Lean (work file, not in this library) checks the count increment and the final growth contradiction for rational data after clearing denominators. Kernel log (work file, not in this library). The mixed inequality and separation limit are hand arguments.

**PROVED, how to build the pair.** Use \(\sum_{m=-n}^n U_{Tmc} f_i\) and a second progression with \(c'/c\) irrational. Only shift zero is shared. Given \(m_1=m\), the second index has \(2n+1-|m|\) choices with an admissible third. Summing gives the coefficient of \(J\). With two factors the square of the count is only of order \(n^2\), exactly the available cost.

For finite colors also sum right translates of each input over the group, shifting each nonidentity color by its own \(T c_{i,g}\). Choose all nonzero parameters across both constructions rationally independent. This kills central nontrivial representations in the color sum. The trivial zero mode must already be absent. Average spectral energies over \(T\in[B,2B]\) at fixed \(n\). All distinct shift cross terms at nonzero frequency average to zero, giving a common sequence of low cost for all six inputs by nonnegativity. A distant-pair comparison transfers the estimate to \(E\).

**CITED / PROVED.** §26 gives the convolution estimate. §27 uses the Dec 19 symmetric-powers paper [H], especially the excess intersection formula and two-cell estimate, to charge overlaps after quotienting out \(J\). For relevant prime periods \(P=\log p\), each copy separately must have disjoint intervals modulo \(P\), all shorter than \(P\). A cross collision at \(P\) or \(2P\) makes \(P\) asymptotic to a mixed shift difference divided by one or two. No within-copy difference can be its integer multiple by independence, with finitely many possible multiples at fixed \(n\). The Artin explicit formula makes the remaining mixed error \(O(e^{-|t|/6})\) per distant pair. Keeping only first powers would leave a possible order-one error from squares. See [the lower bound](distant-dual.md).

## Limits

Lower semicontinuity of \(E\) and a \(Q\)-contractive smooth approximate identity extend equality from smooth triples to an \(L^1\) limit with common compact support, as in the paper. Homogeneity alone gives no mixed inequality. For scalar nonnegative signals on the integers, \(E(f)=(\sum f)^2\) has multiplicative convolution but costs \(n^2\) on the inputs.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), highest priority for a preliminary test.** Try a defect of a quadratic response to translated insertions after subtracting the common local contribution on the two tori. Test the four-term inequality on two copies with one shared insertion, first along a single commuting character. Check the convolution estimate on the same normalization. A surviving constant Fourier component or a cost of order \(n^2\) kills the three-factor gain. The scalar pressure difference alone has no such convolution law. Repetitions on a fixed periodic torus eventually collide. An auxiliary noncompact parameter or a justified order of limits is needed. Open.

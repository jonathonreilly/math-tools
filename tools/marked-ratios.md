---
name: Single marked insertion at a common stopping scale
does: Cancel an uncontrolled short-distance normalization and recover a finite amplitude from consecutive sizes.
use_when: One defect may be large, while its residual contracts and the local calculation can be copied in two geometries.
kind: comparison
field: Critical planar spin fields
status: proved
checked: CHECKED scalar extraction, relative error margins, reciprocal scale sum and telescoping here.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-Center-Magnetization-in-the-Planar-XY-Model-October-5-2026/paper.pdf §§7.3–7.4, 8.2–8.5, insertion algebra and enlargement | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-critical-logarithmic-correction-for-the-planar-XY-model-October-5-2026/paper.pdf §§3.4, 6.1–6.3, 7, common extraction and summation
found: 2026-12-22
---

## Statement

**PROVED.** Suppose an exact integration step on background partitions has scalar \(p=\prod_b(1+a_b)\), all factors positive, and an exact one-insertion expansion with a formal mark \(\epsilon^2=0\). Write \(\mathcal Z\) for its unmarked term and \(\mathcal I\) for its marked term. If \(a_b\) becomes \(a_b+\epsilon a'_b\) and the residual insertion becomes \(I_+=\mathcal T(K)I\), the integrated combination \(\sigma\mathcal Z+\mathcal I\) is
\[
 p\left[\left(\sigma+\sum_b a'_b/(1+a_b)\right)\mathcal Z_+ +\mathcal I_+\right].
\]
No small bound on \(\sigma\) or initial \(I\) enters this identity.

Here is the resulting **CHECKED** amplitude criterion. Let \(M_n>0\), \(L\ge2\) integer, \(a=8\pi,\ \ell=\log L\). For each pair \(n=L^j,L^{j+1}\) suppose
\[
 M_n=e^{-g_n/(2a)}D_j c_j T_{j,n}+r_{j,n},\quad D_j,T_{j,n}>0,\quad
 \sum_j\max_{n}|r_{j,n}|/M_n<\infty .
\]
The same \(D_j,c_j\) occur at both sizes. Suppose \(g_{L^j}=2\pi\ell j+d_j\) with \(d_j\) convergent, and
\[
 \log(T_{j,L^{j+1}}/T_{j,L^j})=
 t_j(g_{L^{j+1}}-g_{L^j})/(2a)+e_j,\quad
 \sum |e_j|<\infty,\quad t_j=1/(2\ell j)+O(\log j/j^2).
\]
Then \(M_{L^j}\sim A (L^j)^{-1/8}(\log L^j)^{1/16}\) for some \(0<A<\infty\). If \(M_{n'}/M_n\to d^{-1/8}\) whenever both tend to infinity with \(n'/n\to d>0\), this holds for all integer sizes. If \(C(r)/M_r^2\to c>0\), its amplitude is \(cA^2\) and both exponents double.

## Why it works

**CHECKED.** Take the coefficient of the mark in the product. Keep the extracted number outside later activity maps. The linear map for the mark may use its own localization. The relative remainder forces \(c_j>0\) eventually. Taking the ratio cancels both common factors. Log increments are
\[
 -\ell/8+1/(16j)-\Delta d_j/(16\pi)+\Delta d_j/(32\pi\ell j)+\text{summable error}.
\]
The unweighted differences telescope. Summation by parts treats the weighted differences using only boundedness of \(d_j\). Every sequence of intermediate size ratios in \([1,L]\) has a convergent subsequence, proving the extension.

**PROVED · Getting the errors.** Copy the whole marked neighborhood, including exclusions, translated lifts and scalar decorations. Stop \(O(\log j)\) steps before the end with \(D\asymp j^{1/10}\) blocks across. Phase integration kills the linear periodic term. Couple the short Gaussian pieces identically on common supports, leaving a long-field difference of order \(1/D\) in scaled derivatives. The costs \(D^4/j^2\) and \(1/(Dj)\) are summable. In the center paper the residual costs \(\operatorname{poly}(j)L^{-2j/3}e^{\epsilon j}\) versus \(M\gtrsim L^{-j/2}\), enough for \(\epsilon<\ell/6\). That paper takes sizes \(L^j/2\), changing only the fixed normalization. See [sparse switching](sparse-switches.md).

## Limits

A merely subleading log increment need not be summable. The crude lower bound and identical marked factors are separate requirements. I did not check all wall, cutoff or analytic norm estimates. **CITED** annular kernel inputs in the bulk paper provide geometry comparisons.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open for observables.** Compare the same smeared local insertion on \(D\) and \(2D\) with one common blocking history. Test the first support winding around the smaller torus and the identity mixing of the insertion. A different scalar on the two boxes, or a residual larger than the centered signal, destroys the cancellation. This controls a marked observable only. It cannot dispose of the unmarked pressure.
- **ARGUED · Four-state Potts logarithmic corrections (2026-12-22), untested.** Try a rigorous consecutive-size magnetic amplitude for the square-lattice model, motivated by [Salas and Sokal's finite-size study](https://arxiv.org/abs/hep-lat/9607030). First test whether all marginal couplings affecting the marked ratio are known to summable accuracy. The XY coefficients must be recomputed.

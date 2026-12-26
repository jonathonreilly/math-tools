---
name: Recovering spectral rank from averaged positive witnesses
does: Bound a source spectral count by the mean of target counts without paying the number of summands.
use_when: A convex approximation controls one positive operator in norm but lower support must survive normalized block averaging.
kind: comparison
field: C*-algebras and tracial weights
status: proved
checked: Codex checked the normalized block direction and sharpened the constant by inverting on the source cut.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-trace-cone-classifies-Razak-Jacelon-stabilizations-September-25-2026/The-trace-cone-classifies-Razak-Jacelon-stabilizations-September-25-2026.pdf §6.2–6.3, lower rank bound under averaging
found: 2026-12-22
---

## Statement

**PROVED** (§6, with rational weights and a common matrix size after zero padding). Let \(y\) be a positive contraction in the target C*-algebra \(Q\), \(H_i\) positive contractions over finite matrix algebras over \(Q\), and \(v_i\) contraction columns of matching sizes over \(Q\). Take probability weights \(\lambda_i\) on a finite list. Let continuous \(g:[0,1]\to[0,1]\) vanish on \([0,\eta]\), \(\eta>0\). Suppose for \(\varepsilon>0\)
\[
 \|y^2-yBy\|<\varepsilon^2/2,\qquad B=\sum_i\lambda_i v_i^*g(H_i)v_i .
\]
For every extended lower semicontinuous tracial weight \(\tau\), write \(d_\tau(a)=\lim_n\tau(a^{1/n})\) on positive contractions, extending with unnormalized internal matrix trace. Then
\[
 d_\tau((y-\varepsilon)_+)
 \le \frac{2\|y\|^2}{\varepsilon^2}
       \sum_i\lambda_i d_\tau((H_i-\eta)_+).
\]
For \(y=0\) the conclusion means zero on the left. The paper uses \(Q=B_0\otimes\mathcal W\otimes\mathcal K\) for separable nuclear complex \(B_0\), \(\mathcal W\) the Razak–Jacelon algebra, \(\mathcal K\) the compact operators. Neither stabilization is needed for the finite normal trace calculation below.

## Why it works

**CHECKED.** On \(p=1_{(\varepsilon,\infty)}(y)\) the sandwich dominates \(\varepsilon^2p/2\). Take the trace and bound each summand by \(\|y\|^2\tau(1_{(\eta,\infty)}(H_i))\). For rational weights \(n_i/N\) realize the average by \(n_i\) repeated diagonal blocks divided in **trace** by \(N\). This preserves the average of the square moments as well. Squaring an arithmetic average of operators would introduce cross terms.

**PROVED** handling of extended values. If the right sum is finite, discard zero weights. Each \(g(H_i)\) then has finite support rank. The positive perturbation comparison gives \((y^2-\varepsilon^2/2)_+\precsim yBy\), and row factorization bounds this by the finite sum of the \(g(H_i)\) in Cuntz order. This places the source cut in the finite part, where normal trace calculus applies with cut slack decreasing to zero. **CITED** here for these Cuntz and weight facts.

**CHECKED — sharper normal trace form.** For a positive contraction \(y\) in a von Neumann algebra and normal trace, let \(\delta=\|y(I-B)y\|<s^2\). On \(p=1_{(s,\infty)}(y)\) invert \(yp\) in the corner, with norm of inverse at most \(1/s\). Then
\[
 (1-\delta/s^2)p\le pBp,\qquad
 (1-\delta/s^2)\tau(p)\le\sum_i\lambda_i\tau(1_{(\eta,\infty)}(H_i)).
\]
In particular the factor is 2 at half the squared cut. The same proof works at a closed positive cut, and for arbitrary probability weights on a finite list. No commutation between \(B\) and \(y\) is required.

**CHECKED — sharp two-direction obstruction.** If \(y^2\) has top two eigenvalues \(x\ge z>0\) and \(\operatorname{Tr}B\le1\) in the ordinary trace, then \(\delta\ge xz/(x+z)\). Indeed the two corresponding diagonal entries \(b,c\) obey \(x(1-b),z(1-c)\le\delta,\ b+c\le1\). Multiply by \(z,x\) and add. On these two dimensions alone \(B=\operatorname{diag}(x,z)/(x+z)\) attains equality. [Slice.lean](../work/openai/b21/Slice.lean) checks the scalar lower bound. To account for all other directions use [dyadic cuts](dyadic-witness.md).

## Limits

Norm accuracy of the positive sandwich, including on a single exceptional vector, is essential. Only averaging the scalar trace error can miss that vector. I did not verify the classification theorem's factor realizations or absorption inputs.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), worth testing.** Use the normalized transfer at fixed physical time as \(y\). If the mean test rank is below \(2(1-\delta/s^2)\), the cut has at most one state including the vacuum. Test whether the sandwich sees two orthogonal slow states under a weakly coupled abelian comparison. A trace tail is still needed. See the worked reduction in the coverage file.
- **ARGUED — tracial classification (2026-12-22), worked in §6.** The lower support test prevents an infinite weight outside a finite ideal from becoming finite when moments on the ideal alone are matched.

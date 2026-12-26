---
name: Two constrained columns from a forced double pivot
does: Delete at most two coordinates from an invertible symmetric matrix while forcing both border columns through an inverse test when one deletion fails.
use_when: You can price one admissible border column but the symmetric minor path may jump by two.
kind: counting
field: Random matrix theory
status: proved
checked: Codex derived the two constraints by solving the inverse column equations directly.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-sharp-exponential-rate-of-singularity-for-symmetric-Bernoulli-matrices-October-3-2026/symmetric-bernoulli-singularity.pdf §7 Lemma 7.1 and §11
found: 2026-12-22
---

## Statement

**PROVED** for bit matrices. **CHECKED** real version. Let \(B\) be invertible real symmetric of order \(r\ge1\) with diagonal in \(S\subset\mathbb R\). Either a principal deletion of one index stays invertible, or a deletion of two indices leaves an invertible \(C\) and both removed columns restricted to the survivors belong to
\[
 \mathcal A(C)=\{v:v^\top C^{-1}v\in S,\ \|C^{-1}v\|_\infty\le1\}.
\]
Use determinant one for the empty minor and quadratic form zero on the empty vector. Iteration gives a principal path down to size zero. For a *fixed* forward path, at a double step with conditionally independent columns of laws \(\mu_1,\mu_2\) given the current data, this necessary double test costs exactly \(\mu_1(\mathcal A)\mu_2(\mathcal A)\).

## Why it works

**CHECKED.** If all single deletions fail, \(B^{-1}\) has zero diagonal. Choose a largest absolute off-diagonal entry \(\kappa\), move its indices last. A vector \((x,0)\) with \(Cx=0\) has image \((0,y)\) under \(B\). Applying \(B^{-1}\) back shows the invertible bottom block \(\kappa\left(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\right)\) kills \(y\), hence \(x=0\). Now solve the last two inverse columns. Their top parts are \(-\kappa C^{-1}v_2,-\kappa C^{-1}v_1\), so maximality gives both norm bounds. The two off-diagonal zero equations in the product give the diagonal tests. For uniform bit columns the probability is \((|\mathcal A\cap\{0,1\}^m|/2^m)^2\) at size \(m\).

## Limits

**CHECKED.** With zero diagonal and just one symmetric off-diagonal pair, a double deletion is unavoidable. The bounds do not price the number of possible paths. Fix paths before estimating and sum over them. Conditioning on a pivot selected after seeing the matrix can destroy independence. The static count in §6 and the exponential moment in §§8–11 are not independently verified.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No direct use. A Wilson transfer kernel does not supply independent random borders. Shared boundary links already spoil the product price.
- **ARGUED · Symmetric discrete random matrices (2026-12-22), open.** For sharp singularity prefactors, check whether the sum over deletion paths costs more than constant-order factors.

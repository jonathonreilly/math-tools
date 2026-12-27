---
name: Counting poles with a shifted Hankel matrix
does: Count simple poles including boundary poles from noisy high Taylor coefficients and continue across them with exponentially accurate fitted principal parts.
use_when: There is an unknown finite pole set, a genuine analytic collar and exponentially small absolute error on increasingly long jets.
kind: computation-to-proof
field: Meromorphic continuation and arithmetic computation
status: proved
checked: Codex checked the inverse block, shifted recurrence, amplified remainder and boundary test by hand. No complexity or arithmetic precision analysis was checked.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L24462-L24595 (Synthetic IV, §50, pole count, rational fit and reading residues)
found: 2026-12-27
---

## Statement

**PROVED** in IV, expressed in the coordinate of its proof. Fix \(g\) meromorphic on a neighborhood of the closed unit disk, regular at zero, with only simple poles \(\alpha_j\) in that disk, residues \(b_j\ne0\), unknown count \(h\). Given \(\hat c_k=[w^k]g+O(2^{-32n})\) uniformly for \(0\le k\le3n\), do the following in exact arithmetic on these estimates.

1. Count the singular values above \(1/n\) of \((\hat c_{n+i+j})_{0\le i,j<n}\). The count \(d\) equals \(h\) for all sufficiently large \(n\).
2. Set \(\hat g=\sum\hat c_kw^k\). Solve for \(q_n(0)=1,\ \deg q_n\le d\) so \(q_n\hat g\) has zero coefficients at \(n+1,\ldots,n+d\). Let \(p_n\) be its truncation through \(n\). This is eventually uniquely solvable. On compact subsets of \(|w|\le1/3\) avoiding poles, \(p_n/q_n-g=O(3^{-n})\).
3. Select fitted poles in \(|w|\le1/4+1/n\). Eventually they correspond bijectively to the true poles in \(|w|\le1/4\). Their locations and residues are accurate to \(O(3^{-n})\), as is the regular remainder throughout \(|w|\le1/4\) after subtracting the respective principal parts on both sides.

## Why it works

**CHECKED.** Subtracting the poles gives a larger disk, so \(c_k=-\sum b_j\alpha_j^{-k-1}+O(\theta^k)\), some \(1/2<\theta<1\). The pure pole matrix has rank at most \(h\). Its leading \(h\)-square is \(V\operatorname{diag}(-b_j\alpha_j^{-n-1})V^{\mathsf T}\), \(V_{ij}=\alpha_j^{-i}\), \(0\le i<h\). The inverse is uniformly bounded even for \(|\alpha_j|=1\). Compression bounds the \(h\)-th singular value from below, and the perturbation norm is \(O(n\theta^n)=o(1/n)\). For \(h=0\) the perturbation is everything.

Reversing columns gives the same fixed-size square at shift \(n+1-h\) in the fit. The true denominator \(q=\prod(1-w/\alpha_j)\) satisfies the equations with \(O(\theta^n)\) residual, so \(q_n=q+O(\theta^n)\) coefficientwise. That estimate alone can lose to a very small pole. Substitute the pole expansion back into all \(h\) equations. They form the fixed Vandermonde system on \(b_j q_n(\alpha_j)\alpha_j^{-n-2}\), proving
\[
 q_n(\alpha_j)\alpha_j^{-n}=O(\theta^n).
\]
The exact degree-\(n\) tail of \(b_jq_n(w)/(w-\alpha_j)\) is
\(b_jq_n(\alpha_j)(w/\alpha_j)^{n+1}/(w-\alpha_j)\) for large \(n\), a rational identity valid past the pole. This gives the claimed bound after division on the compact set. Integrate the fit and \(w\) times the fit around each small circle. The zeroth moment detects a nonzero residue and their ratio gives the pole. Simple-root convergence and the \(1/n\) margin handle the boundary. Apply the maximum principle on a slightly larger circle after removing the inside poles.

**CITED** IV fits a rescaled logarithmic derivative. Its earlier global continuation, using II and III, supplies the meromorphic input. A center far to the right makes the truncated Euler series accurate. The present argument alone supplies neither input. See [query normalization](query-normalized-pade.md) for a varying center.

## Limits

The onset depends on the collar, residues and inverse Vandermonde norm. This is eventual recovery for a fixed function, with no finite stopping certificate from a stable count alone. Relative error in an exponentially growing coefficient can overwhelm a smaller pole. Pole collisions and growing families need new estimates.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open for diagnostics.** Fit the logarithmic derivative of the ratio of partition functions so exactly shared poles cancel first. Test the first nonzero jet and the separation of the remaining poles as the volume doubles. The centered Wilson difference has a zero of order \(4D\) for \(D\ge5\), so any jet of the derivative through degree \(3n<4D-1\) is blind. This already rules out a fixed-order test at that center. See [signed corrections](matched-fisher-zeros-openai-1225-b.md).
- **ARGUED · Riemann hypothesis, untested.** In a fixed disk fit the logarithmic derivative of the completed zeta function. A certified off-line pole could falsify the hypothesis. Eventual accuracy gives no all-height exclusion.

---
name: Charging a positive transfer residual without a known vacuum
does: Bounds log trace doubling by scalar insertion costs after eliminating a trial direction from a growing Gram matrix.
use_when: A transfer power is assembled by positive contributions while a large unknown rank-one part obscures its spectral tail.
kind: decay-and-gaps
field: Matrix analysis and lattice field theory
status: conditional
checked: Codex derived the conditional test by hand. Lean checked the update identity and finite scalar budget. No Wilson estimate
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Euclidean-Steinitz-Bergstrom-theorem-September-24-2026/The-Euclidean-Steinitz-Bergstrom-theorem-September-24-2026.pdf §4, Controlling the accumulated gain, for the method only. The pivot and transfer criterion are derived here
found: 2026-12-26
---

## Statement

**CHECKED, conditional application.** Let $K\ne0$ be a positive semidefinite real symmetric matrix written as $\sum_{j=1}^m v_jv_j^*$ and $K_j$ its partial sums. Fix a unit vector $f$ with $v_1^*f\ne0$. For $j\ge1$ set
\[
 a_j=f^*K_j f,\quad b_j=K_j f,\quad
 S_j=K_j-b_j b_j^*/a_j,\qquad L=\|b_m\|^2/a_m.
\]
For each $j\ge2$ use the preceding $a=a_{j-1}, b=b_{j-1}$, set $d=v_j^*f$ and compute
\[
 u=\sqrt{\frac{a}{L(a+d^2)}}(v_j-db/a),\quad R=(I+S_{j-1}/L)^{-1},\quad
 s=u^*Ru,\quad t=u^*R^2u.
\]
Let $E=\sum_{j=2}^m[\log(1+s)-t/(1+s)]$. For $z=\sqrt{2E}<1$ the eigenvalues $\lambda_1\ge\lambda_2\ge\cdots$ of $K$ satisfy
\[
 \sum_{i>1}(\lambda_i/\lambda_1)^2
 \le\|S_m/L\|_{\rm HS}^2\le \left(\frac{z}{1-z}\right)^2,\qquad
 0\le\log\frac{(\operatorname{tr}K^2)^2}{\operatorname{tr}K^4}
 \le 2\left(\frac{z}{1-z}\right)^2 .
\]
In particular $E\le1/6272$ bounds the excited sum by $1/3025$. One can replace $L$ throughout by any fixed positive lower bound for $\lambda_1$.

**CHECKED converse with slack.** If $K$ also has an entrywise nonnegative kernel, take $f(x)=\|K(x,\cdot)\|_2/\|K\|_{\rm HS}$ and use the specified $L$. With no intermediate contractions,
\[
 \sum_{i>1}(\lambda_i/\lambda_1)^2\le 1/3249\quad\Longrightarrow\quad E\le1/6272 .
\]
For an infinite kernel take $E$ at the limiting residual with the final scale. This gives a trial determined entirely by row norms.

## Why it works

**CHECKED.** Cauchy–Schwarz for $K_j$ gives $S_j\succeq0$, $S_1=0$, and $L\le\lambda_1$ by rank-one domination. Expanding the updated outer product gives
$S_j/L=S_{j-1}/L+uu^*$. There is no off-diagonal positivity assumption. Set $p_2(x)=\log(1+x)-x/(1+x)$, the quadratic endpoint of [relative-gain](relative-gain.md). The determinant lemma and the inverse update $R\mapsto R-Ruu^*R/(1+s)$ give the displayed cost as the increment of $\operatorname{tr}p_2(S_j/L)$. It is nonnegative and equals
\[
 p_2(s)+\frac{\|(S_{j-1}/L)^{1/2}Ru\|^2}{1+s}.
\]
The two terms measure the new vector alone and its overlap with earlier vectors. For each eigenvalue $x$ of $S_m/L$ set $w=x/(1+x)$. Then $p_2(x)=-\log(1-w)-w\ge w^2/2$. Hence $\sum w^2\le2E$, every $w\le z$, and $x\le w/(1-z)$. The residual dominates the best rank-one squared error $\sum_{i>1}\lambda_i^2$ by projecting away the range of $b_m b_m^*$. Retain just $\lambda_1^4$ in the denominator and use $\log(1+y)\le y$.

For a positive Hilbert–Schmidt operator use a complete orthonormal list $e_j$ with $v_j=K^{1/2}e_j$ and $v_1^*f\ne0$. In a separable real space $K_m\to K$ in Hilbert–Schmidt norm since the square root is Schatten four and its finite-rank truncations converge in that norm. Both $a_m,b_m$ converge with $a_\infty>0$. Use the final $L$ for all prefixes, or the corresponding $L_m$ for each finite proof and a limsup cost bound. The spectral conclusion passes by norm continuity.

**CHECKED converse.** Normalize $\lambda_1=1$, denote the excited sum by $x$, and take a nonnegative unit top eigenfunction $h$ (absolute value can only improve its Rayleigh quotient). Row Cauchy–Schwarz gives $f\ge h/\sqrt{1+x}$, so $\alpha=|\langle f,h\rangle|^2\ge1/(1+x)$. The contribution of $h^\perp$ to $a=\langle f,Kf\rangle$ is at most $\sqrt{x}(1-\alpha)\le\alpha x^{3/2}$. Thus $L=\|Kf\|^2/a\ge1/(1+x^{3/2})$. Since $K=S+bb^*/a$ with both terms positive, $\|S\|_{\rm HS}^2+L^2\le1+x$. Now $p_2(t)\le t^2/2$ gives
\[
 2E\le\|S/L\|_{\rm HS}^2\le(1+x)(1+x^{3/2})^2-1<1/56^2
\]
for $x\le1/57^2$. The last comparison is checked in [Lean](../work/Checks.lean). For a fixed $L$, the increasing residuals $S_j$ converge in Hilbert–Schmidt norm to $S$. Their ordered eigenvalues converge individually and are dominated by those of $S$, giving trace convergence for $p_2$ by the same quadratic bound.

## Limits

This is a sufficient criterion. With no contractions the cost telescopes exactly to $\operatorname{tr}p_2(S_m/L)$. Reordering cannot improve the total. One needs an independent upper bound on the sum of local terms. A poor trial can be disastrous. For $K=\operatorname{diag}(1,\epsilon)$ and $f$ the second vector, $0<\epsilon<1$, the true excited sum is $\epsilon^2$ but $S_m/L$ has eigenvalue $1/\epsilon$. For complex vectors use $d=v_j^* f$, replace $d^2$ in the denominator by $|d|^2$ and $db$ by $\bar d b$.

If an intermediate $K$ changes to $CKC^*$ with $\|C\|\le1$ and the new trial satisfies $C^*f'=\gamma f$, $\gamma\ne0$, the residual changes exactly to $CSC^*$. With fixed $L$ its trace potential decreases. The sum of positive insertion costs still suffices. Arbitrary changes of the trial need a separate error bound.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth trying with relative-gain. Take $K=T^{D/2}$ on each of the four spatial sections. For any orthonormal test list $g_i$, the compressed matrix $[g_i^*S_mg_j]$ must have squared Hilbert–Schmidt norm at most $L^2/3025$ if this criterion passes. First use gauge-invariant commutators of two loops sharing a base point and compare their complement, including center-sensitive observables. Failure rejects this trial and budget. The Wilson upper bound is open. See the [worked test](../transfer-test.md).

---
name: Counting the excited trace by a polynomial in four short heat traces
does: Exclude a second large eigenvalue and bound every remaining mode without knowing the ground energy.
use_when: Several periodic lengths on the same cross-section are available and a cluster of small eigenvalues swamps a raw moment.
kind: decay-and-gaps
field: Spectral theory, conditional transfer application
status: conditional
checked: CHECKED by Codex by hand and in Lean 4.37.1 for finite lists, the moment expansion, threshold arithmetic and a blind spot.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Ramanujan-Arthur-Decompositions-of-Cuspidal-Functions-at-Full-Finite-Level-September-24-2026/paper.pdf §5, filtered diagonal (inspiration only) | https://github.com/openai/math/blob/25d68c071b/preprints/An-unconditional-first-moment-for-cubic-Gauss-sums-September-25-2026/paper.pdf §4, corrected square (inspiration only). Local derivation and ../work/Filtered.lean
found: 2026-12-26
---

## Statement

**CHECKED here, conditional on short-time data.** Neither source claims this test. Let $T\ne0$ be positive semidefinite self-adjoint with $F=T^t$ trace class for an integer $t\ge1$. Write $Z_k=\operatorname{Tr}(F^k)$, counting multiplicities. Pick a real $b$ and form
$$C=Z_3-2bZ_2+b^2Z_1,\quad B=Z_4-2bZ_3+b^2Z_2.$$
Require $C>0$. Choose any $0<a\le B/C$. If
$$4b\le a,\qquad Z_1\le9a,\qquad 20C\le21a(a-b)^2,\tag{1}$$
then for every integer $D\ge16t$, with $\lambda_0=\|T\|$,
$$\frac{\operatorname{Tr}T^D}{\lambda_0^D}-1\le 1/4096,\qquad
2\log\operatorname{Tr}T^D-\log\operatorname{Tr}T^{2D}\le 1/2048.$$

Take $a=B/C$ with exact data. For intervals use a lower bound for $B$ and an upper bound for $C$ in this ratio, with a separate positivity check. At fixed $b$, $a(a-b)^2$ increases on the permitted range. Scaling $F,b,a$ together leaves the tests unchanged.

**CHECKED rejection without a parameter search.** Define
$$d_2=Z_1^2-9Z_2,\quad d_1=Z_1Z_2-9Z_3,\quad d_0=Z_1Z_3-9Z_4.$$
If $d_2>0$ and $d_2d_0>d_1^2$, no real $b$ works. Indeed $Z_1 C-9B=d_2 b^2-2d_1 b+d_0$ is then strictly positive everywhere, contradicting $Z_1\le9a$. With exact rational moments one can decide the whole test by isolating the real roots of the following polynomials and checking the signs at the roots and on each complementary interval. The required signs are
$$C>0,\quad B>0,\quad B-4bC\ge0,\quad 9B-Z_1 C\ge0,\quad 21 B(B-bC)^2-20C^4\ge0.$$
Treat identically zero polynomials as constants. These degrees are at most eight. Monotonicity permits taking $a=B/C$, and multiplication by $C^3>0$ gives the last condition. The test is only sufficient for the trace bound even though these signs decide its feasibility.

## Why it works

**CHECKED.** Write $x_i=\lambda_i(F)/a$ in decreasing order, $s=b/a$ and $w(x)=x(x-s)^2$. The corrected square $C$ is the trace of $F(F-bI)^2$, so $B/C$ is a weighted mean of its underlying $F$-eigenvalues. Thus $x_0\ge1$. In particular
$$w(x_0)\ge(1-s)^2,\qquad
\sum_{i>0}w(x_i)\le (1-s)^2/20.$$
If $x\ge1/2$ then $3(x-s)\ge1-s>0$ and $w(x)\ge(1-s)^2/18$. This rules out even one more such value. The polynomial misses the entire eigenspace at $s$. The unfiltered trace controls all remaining modes by the estimate
$$\sum_{i>0}(\lambda_i(T)/\lambda_0)^D\le\sum_{i>0}x_i^{16}
\le2^{-15}\sum_{i>0}x_i\le8/32768.$$
These inequalities hold for a countable spectrum by absolute summability. Keeping the top summand in the doubled trace and using $\log(1+u)\le u$ finishes.

**CHECKED implementation.** [Filtered.lean](../work/Filtered.lean) proves the normalized finite-list result over ordered commutative rings, including conversion of the four moments. [Calibration.lean](../work/Calibration.lean) proves the parameter-free rejection and the polynomial identity for clearing the cap. Root isolation was not implemented. The countable weighted mean, spectral calculus, logarithm and identification with Wilson traces are hand arguments or assumptions. No operator or Wilson theorem was run in Lean.

## Limits

**CHECKED.** For eigenvalues $4$ and $N$ copies of $1$, take $b=1$. Then $C=36$, $B=144$, $a=4$ independently of $N$. For $N=32$ all tests pass even though $Z_3/4^3=3/2$. For $N=4^{16}$ the filtered tests still pass but the raw trace fails, the excited mass at $16t$ is one and the log cost exceeds $\log 2$. For this family $d_2d_0-d_1^2=36N(N-32)(N-5)$, so the rejection catches every $N>32$ irrespective of the chosen root. Such lists occur even for positive-entry matrices $I+3uu^*$ with $u$ the normalized constant vector. The test is sufficient only. A spectrum $(1,0.55)$ fails the half-height exclusion for every calibration yet has $0.55^{16}<1/4096$.

Both short-time trace size and a concentrated filtered spectrum are real demands. Subtracting approximate extensive free energies without interval control is unsafe. This finite test differs from the dyadic-trace-ratio entry, which needs a sequence of times and assumes simplicity.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. Use $t=\lfloor D/16\rfloor$ with $D\ge48$ on each of four successive rectangles. Try the two strict determinant inequalities before choosing $b$. A second eigenvalue at least half the top at this short time defeats every choice. These filters also apply to U(1). Wilson-specific uniform control on the selected family is missing.
- Spectral gaps of reversible chains (2026-12-26) — CHECKED on the two-cluster example above. ARGUED, untested for chains with a narrow band of fast eigenvalues and computable return traces.

---
name: Square-root normalization of a Gaussian quadratic
does: Turn any trace-one covariance into a quadratic of fixed variance that changes little when its averaging set changes.
use_when: The covariance can be rank one, diffuse, singular or unknown when the test is chosen.
kind: concentration
field: Probability and equivariant operator algebras
status: proved
checked: CHECKED by Codex by eigenvalue integration, trace-norm duality and tests at both extreme ranks.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equivariant-Jiang-Su-Stability-for-Amenable-Actions-in-the-Unital-Stably-Finite-Case-October-5-2026/paper.pdf — §4, Gaussian estimates and steps 2–3 (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equivariant-Jiang-Su-Stability-for-Amenable-Actions-in-the-Unital-Stably-Finite-Case-October-5-2026/build/sections/gaussian.tex#L218-L330)
found: 2026-12-26
---

## Statement

PROVED. Let $v_g$ be arbitrary unit vectors in a finite-dimensional real inner-product space, $W$ standard Gaussian and $E,F$ nonempty index sets of size $n$. Write $P_E=n^{-1}\sum_{g\in E}v_gv_g^t$ and $q_B=W^tBW-\operatorname{Tr} B$. For a real polynomial $p$ with $p(0)=0$ and $\sup_{[0,1]}|p(x)-\sqrt{x}|\le\eta/\sqrt n$, $0\le\eta<1$, put $B_E=p(P_E)$. Then
$$
 \sqrt2(1-\eta)\le\|q_{B_E}\|_2\le\sqrt2(1+\eta),\qquad
 |\mathbb E e^{itq_{B_E}}|\le (1+4t^2(1-\eta)^2)^{-1/4},
$$
$$
 \|q_{B_E}-q_{B_F}\|_2\le\sqrt2(\sqrt{|E\triangle F|/n}+2\eta).
$$
The exact square root works with zero error. Use the same $W$ in both tests.

## Why it works

For real symmetric $B$, diagonalization gives variance $2\sum\lambda_i^2$ and characteristic modulus $\prod(1+4t^2\lambda_i^2)^{-1/4}$. Taking the square root makes the squared Hilbert–Schmidt norm exactly one. Since $p$ vanishes on the kernel, the approximation costs at most $\eta$ in that norm. CHECKED for $a,b$ the two positive square roots, pairing $a^2-b^2=a(a-b)+(a-b)b$ with $\operatorname{sign}(a-b)$ gives $\operatorname{Tr}|a-b|(a+b)\ge\|a-b\|_{HS}^2$ in the difference eigenbasis. The trace norm of the covariance difference costs only the symmetric difference fraction.

With $R_{gh}=v_g^tv_h$, $\xi_g=v_g^t W$, implement the monomial $x^j$ using
$n^{-j}\sum_{g_1,\ldots,g_j\in E}R_{g_1g_2}\cdots R_{g_{j-1}g_j}(\xi_{g_1}\xi_{g_j}-R_{g_jg_1})$. This is why empirical moments suffice without a square root of a noncommuting array.

## Limits

CHECKED the unmodified quadratic has variance $2/n$ on orthogonal vectors and $2$ on identical vectors. The polynomial degree can depend on $n$. The resulting almost invariance is in tracial or probabilistic $L^2$. It gives no operator-norm bound. I did not verify the entire equivariant absorption argument.

## Tried on

- Yang–Mills (2026-12-26). ARGUED useful as a negative control. Spatial averaging of fluctuations can manufacture almost invariant variables even in an independent Gaussian field. Such invariance alone says nothing about the time-transfer spectrum. No direct use for the seed.

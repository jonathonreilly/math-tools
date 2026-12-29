---
name: Log-curvature from two moment rows of a positive kernel
does: Prove strict convexity of negative log-density curvature for a convolution by ordering its rates and integrating fourth-order minors.
use_when: Two convolution identities reproduce the first and second powers of the observation point and their weight ratio increases.
kind: bound
field: Probability and total positivity
status: proved
checked: CHECKED (Codex) by partial fractions, the two determinant signs and a separate two-rate calculation. The infinite limit and the full counterexample range were not rechecked.
source: https://github.com/yuk1yaX/chernoff-curvature/blob/11e54e92196f4f070b4768b99ff71bdaf58676f2/paper.pdf pp. 2–5, Thm 2 and eqs. (3)–(8), p. 8, Prop. 3
found: 2026-12-28
---

## Statement

PROVED. Let $p$ be the density of a sum of $m\ge2$ independent gamma variables with common shape $\alpha\in\{1,2\}\cup[3,\infty)$ and rates $0<\lambda_1<\cdots<\lambda_m$. Put $d_j=\sum_{k\ne j}(\lambda_k-\lambda_j)^{-1}$. If $d_1\ge\cdots\ge d_m$, then $V=-(\log p)''$ satisfies $V>0,V'<0,V''>0$ on $(0,\infty)$.

## Why it works

CHECKED. Set $R(x,u)=p(x-u)/p(x)$, zero for $u\ge x$, $K=\alpha\sum e^{-\lambda_j u}$ and $L=(1+\alpha)u+2\alpha\sum d_je^{-\lambda_j u}/\sum e^{-\lambda_j u}$. Then $\int KR\,du=x$, $\int KLR\,du=x^2$ on $u\ge0$. Multiply by $p$ and Laplace transform. For $z_j=1/(s+\lambda_j)$, each cross term splits as $z_j z_k=(z_j-z_k)/(\lambda_k-\lambda_j)$. The weighted mean in $L$ has derivative $-\operatorname{Cov}(d,\lambda)\ge0$.

PROVED. Ordered translation minors of $p$ through order four are nonnegative by truncated-power differencing and convolution. For increasing nodes let $B(u)$ be the row of $R$ values. The first two rows $B(0),B'(0)$ are $1,\psi=-(\log p)'$ by coalescence. Integrate a third row against $K$ to obtain $x$, and a fourth against $KL$ to obtain $x^2$. Antisymmetry leaves the positive factor $L(w)-L(u)$ on $u<w$. CHECKED moving $\psi$ last takes one swap for three nodes and two for four, proving $\psi''\le0,\psi'''\ge0$. Strictness comes from the span of four derivative rows for $m\alpha\ge4$. For three exponentials use a shift between the last two nodes so only the last entry survives. For two, spacing $\delta$ gives $V=\delta^2 e^{-\delta x}/(1-e^{-\delta x})^2$.

## Limits

PROVED. At Airy rates the missing tail of the logarithmic derivative orders $d_j$. Arbitrary positive distinct rates do not suffice. The paper gives $1,k+1,\ldots,2k$ for $k\ge131$ with $V''(\log2)<0$.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED fails as a direct time-kernel argument. A positive sum of two distinct decaying exponentials has strictly convex log by tilted variance, the opposite of the required translation-minor sign.

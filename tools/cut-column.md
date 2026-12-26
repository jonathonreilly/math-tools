---
name: Removing a column by inverse transfer insertion
does: Bounds cut entropy in terms of a finite-size excess and a one-site difference of pressures.
use_when: A positive two-dimensional bond model admits a cut in one direction and a transfer matrix in the other.
kind: bound
field: Statistical mechanics
status: proved
checked: Codex · Checked cancellation of the cut weights, exponent count and variational bound. Did not audit the distant-cut limit.
source: https://github.com/Jehu-Lara/yang-mills/blob/128eead22451eaf123e01aa6a4a3ad0e70166c7b/G24/paper/uniform-gap-excess.tex §§3–4, one cut and entropy lemmas
found: 2026-12-26
---

## Statement

**PROVED.** Use real symmetric positive definite $q\times q$ matrices $w,k$ with strictly positive entries as horizontal and vertical bond weights. Put $K=k^{\otimes L}$ and $V_L(x)=\prod_{i\bmod L}w(x_i,x_{i+1})$ diagonal. Let $\lambda_L$ be the top eigenvalue of $K^{1/2}V_L K^{1/2}$, $f=\lim L^{-1}\log\lambda_L$, $E(L)=\log\lambda_L-fL$, $\eta=E(L-1)-E(L)$. In $n$ consecutive rows of the infinite cylinder of circumference $L\ge3$, split bond $(L,1)$ as $w^{1/2}w^{1/2}$ and leave the two inner indices open. Normalize by the uncut partition function in the infinite-height limit. The resulting cut matrix $\sigma$ is a state (a reduced column transfer state). For every integer $n,\ell\ge1$,
\[
 S(\sigma)\le nE(\ell)+\ell(\log(C/k_{\min})-f)+(n+1)\ell\eta,\qquad
 C=q k_{\max}^2w_{\max}^2/w_{\min},
\]
where extrema are over entries and $S=-\operatorname{Tr}\sigma\log\sigma$.

## Why it works

**CHECKED.** Set $S_n=(w^{1/2})^{\otimes n}\operatorname{diag}(\prod_{i<n}k(x_i,x_{i+1}))(w^{1/2})^{\otimes n}$. Inserting $S_n^{-1}$ identifies the two ends and removes the duplicate vertical bonds. At each end express the boundary using the positive unit Perron vector of $V_L^{1/2}KV_L^{1/2}$. Deleting the last spin costs $k_{\max}w_{\max}/\sqrt{w_{\min}\lambda_L}$ per end and summation costs $\sqrt q$ per end by Cauchy–Schwarz. There are $n-1$ internal transfers and two boundary transfers, hence $\operatorname{Tr}(\sigma S_n^{-1})\le C(\lambda_{L-1}/\lambda_L)^{n+1}$. Jensen gives a lower bound on $\operatorname{Tr}(\sigma\log S_n)$. The lower bound is $(n+1)(f-\eta)-\log C$. Apply the Gibbs variational principle to $\sigma^{\otimes B}$ with $S_{Bn}^\ell$ using $S_{Bn}\ge k_{\min}^{B-1}S_n^{\otimes B}$ and operator monotonicity of log. Divide by $B$ and use $\lim B^{-1}\log\operatorname{Tr}S_{Bn}^{\ell}=n\log\lambda_\ell$ by transferring across the strip.

## Limits

Take log before multiplying by $\ell$. A matrix power need not preserve order. The proof uses no assumed gap here. In the application a gap additionally controls the overlap extracted by cross-gluing two cuts. Neither zeros in the weight nor a singular transfer are covered.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed as a uniform bound.** Grouping a growing cross-section into one spin already makes $\log q$ grow for a finite spin alphabet. For continuous spins the diagonal identification need not even be bounded on $L^2$. Test the norm of that restriction on normalized thin tubes around the diagonal before attempting an inverse insertion.

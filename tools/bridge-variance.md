---
name: Midpoint variance versus endpoint displacement
does: A three-slice variance comparison bounds the transfer norm with a sharp constant stable under independent products.
use_when: Counting all excited states is too costly but one can resample the interior of a path given both ends.
kind: decay-and-gaps
field: Reversible Markov processes
status: conditional
checked: Codex derived the operator argument and the sharp binary example by hand. Lean checked scalar algebra only.
source: Original synthesis in ../transfer-test.md, inspired by https://github.com/anthropics/formal-math/blob/main/vp-vnp/paper.pdf Appendix F and https://arxiv.org/html/2610.17090v1 §9.4.1
found: 2026-12-22
---

## Statement

**CHECKED** by hand, a separate deduction here. On a standard Borel space let $X,Y,Z$ be three consecutive states of a stationary reversible Markov chain with operator $0\le K\le I$ on $L^2(\pi)$. Put
\[
 A(f)=\mathbb E\operatorname{Var}(f(Y)\mid X,Z),\qquad
 B(f)=\tfrac12\mathbb E|f(X)-f(Z)|^2 .
\]
Variance of a complex variable means squared norm about the mean. If $A\ge cB$ on a dense linear domain with $1/2<c<1$, then on the orthogonal complement of the fixed space
\[
 \|K\|\le\sqrt{(1-c)/c}.
\]
For $K=\exp(-\tau H)$ this gives gap at least $\log(c/(1-c))/(2\tau)$ off the kernel. Finite independent products preserve the same $c$.

## Why it works

Predict $f(Y)$ with $g(X)+g(Z)$. The loss is $\|f\|^2-4\Re\langle g,Kf\rangle+2\langle g,(I+K^2)g\rangle$. Minimize at $g=(I+K^2)^{-1}Kf$. Thus
$c(I-K^2)\le A\le (I-K^2)(I+K^2)^{-1}$
in form order by continuity. Spectral intervals strictly above the proposed bound and below 1 violate this inequality, so they have zero projection.

Write $A=I-M$, where $M$ is the operator for refreshing the middle from both endpoints after sampling endpoints from the middle. It is a conditional expectation followed by its adjoint, hence positive. It tensors for independent products. With $p(x)=1-c+cx$, the premise is $M\le p(K^2)$. Tensor positive inequalities one factor at a time and use $p(xy)-p(x)p(y)=c(1-c)(1-x)(1-y)\ge0$ on the joint spectrum of the separate factors.

**CHECKED** alternative on a smaller test family. It suffices to test $f=(I-K^4)K^{2n}u$ for $u$ in a dense set and every $n\ge0$. Put $h_n=(I-K^2)K^{2n}u$, $s_n=\|h_n\|^2$ and $t_n=\|Kh_n\|^2$. Using $g=Kh_n$ gives loss $s_n-s_{n+1}$, while $B(f)=s_n+t_n-s_{n+1}-t_{n+1}$. Hence $R_n=(1-c)s_n-ct_n$ is nonincreasing. For $y_n=\|K^{2n+1}u\|^2$, $t_n\le y_n-y_{n+1}$ by contraction. So $y_{n+1}\le y_n+R_0$, forcing $R_0\ge0$. The range of $I-K^2$ is dense off the fixed space. This proves the same rate. The [sequence implication](../work/anthropic/b00/Moments.lean) is kernel checked.

## Limits

The symmetric binary kernel $(1+\lambda ss')/2$, $0<\lambda<1$, has conditional middle mean $\lambda(X+Z)/(1+\lambda^2)$, so $A/B=1/(1+\lambda^2)$ and the norm bound is sharp. For four independent copies with $\lambda=1/2$ the pointwise transition ratio $M/K^2$ for flipping all spins is $(4/5)^4<1/2$ although the form estimate holds at $4/5$. The criterion does not force a simple fixed space. A single test observable cannot certify a dense sector.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, open.** Work in a stationary ground-state path measure at fixed physical time separation. Polarize the two forms on gauge-invariant loop products. A negative generalized test direction rejects the proposed $c$ at that scale. A sequence approaching $1/2$ from above obstructs a uniform improvement on that sequence. Passing finite tests does not prove the comparison or identify the continuum phase.
- Product spin chains (2026-12-22) — **CHECKED, worked.** The binary calculation and tensorization give a volume-independent sharp comparison even with an exponentially growing normalized trace.

---
name: Relative Schatten control through noncommuting contractions
does: Controls all surviving positive increments from a scalar trace budget even when old and new modes rotate.
use_when: Positive insertions alternate with simultaneous contractive congruences and small eigenvalues must cost less than their trace.
kind: multiscale
field: Matrix inequalities
status: proved
checked: Codex checked the conjugation and derived a family of relative trace inequalities by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Euclidean-Steinitz-Bergstrom-theorem-September-24-2026/The-Euclidean-Steinitz-Bergstrom-theorem-September-24-2026.pdf §4, Controlling the accumulated gain
found: 2026-12-26
---

## Statement

**PROVED** inside the filtered recursion. **CHECKED** the following extracted form uses only the gain part of its budget. Start with finite real symmetric $Z\succeq0,V=0$ and repeat finitely many operations. Either replace both by $C(\cdot)C^T$ with $CC^T\preceq I$, or add $B\succeq0$ to $V$. Write $D=Z+V$, $a=3/2,\ c=a2^a$,
\[
p(x)=\int_0^x \frac{\sqrt u}{(1+u)^{3/2}}\,du,\qquad
E=\sum_{\rm additions}\operatorname{tr}(p(D+B)-p(D))
\]
using the pre-addition $D$. If $cE\le1/16$, at the end
\[
\operatorname{tr}\left[((I+Z)^{-1/2}V(I+Z)^{-1/2})^{3/2}\right]\le cE,\qquad
V\preceq(cE)^{2/3}(I+Z).
\]
In particular $\|V\|_{\rm HS}\le(1+\|Z\|_{\rm op})(cE)^{2/3}$.

## Why it works

Set $S=I+Z,\ A=S^{-1/2}VS^{-1/2}$ and $G=\operatorname{tr}A^a$. Under congruence, $(I+CZC^T)^{-1/2}CS^{1/2}$ is a contraction since $CC^T\preceq I$, so eigenvalue comparison decreases $G$. During a linear insertion put $J=I+D,\ H=J^{-1/2}VJ^{-1/2}$. The polar decomposition of $T=S^{-1/2}J^{1/2}$ gives $T^TT=(I-H)^{-1}$ and $A=THT^T$. Hence
\[
T^TA^{1/2}T=H^{1/2}(I-H)^{-3/2}.
\]
While $G\le1$ the eigenvalues $h/(1-h)$ of $A$ are at most one. Thus $H\preceq I/2$ and $H\preceq D(I+D)^{-1}$. Square-root monotonicity and conjugation by $J^{-1/2}$ give $S^{-1/2}A^{1/2}S^{-1/2}\preceq 2^{3/2}p'(D)$. Pair with the PSD derivative and integrate. A first hit of $G=1$ would imply $1\le cE$. **CHECKED** the last norm bound uses $\|A\|_2\le\|A\|_{3/2}$ for Schatten norms and $V=S^{1/2}AS^{1/2}$.

**CHECKED extension.** For $1<b\le2$ replace $p$ by
\[
 p_b(x)=\int_0^x u^{b-1}(1+u)^{-b}\,du
       =\int_0^{x/(1+x)}\frac{w^{b-1}}{1-w}\,dw
\]
and write $E_b$ for the same sum with this function. For the same operations, including rectangular contractions, there is an estimate without a stopping threshold,
\[
 \operatorname{tr}p_b(A)\le E_b.
\]
Indeed the congruence argument works for every increasing potential vanishing at zero by ordered singular values. During insertion the polar identity gives
\[
 T^*p_b'(A)T=(I-H)^{-1}p_b'\big(H(I-H)^{-1}\big)=H^{b-1}.
\]
The derivative of the relative trace in direction $B$ is therefore
$\operatorname{tr}(B J^{-1/2}H^{b-1}J^{-1/2})$. Compare $H$ with $D(I+D)^{-1}$ and use monotonicity of the power $b-1$ to bound this by $\operatorname{tr}(B p_b'(D))$. For $0<r=b-1<1$, monotonicity follows by representing $x^r$ as a positive multiple of $\int_0^\infty x(x+t)^{-1}t^{r-1}\,dt$ and using inverse order. At $r=1$ it is immediate. Trace differentiation holds even at zero by uniform polynomial approximation of the continuous derivative on the spectral interval and integration along the insertion. Sum from $V=0$.

Consequently if $u=(b E_b)^{1/b}<1$ then $\|A\|_{S_b}\le u/(1-u)$, since each transformed eigenvalue $w=x/(1+x)$ costs at least $w^b/b$. This sharper estimate and the endpoint $b=2$ are my deductions. The paper uses $b=3/2$ and a small-budget comparison.

## Limits

No trace-norm estimate follows uniformly in rank. A single insertion $I_n/n$ has trace 1 and $E\le 2/(3\sqrt n)$. The exponent $3/2$ is used inside a trace. Applying operator monotonicity at that power would be invalid. Infinite spectra require a separate approximation argument.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth trying together with [pivot-residual](pivot-residual.md). Use the half-time transfer power so the squared Hilbert–Schmidt norm counts every excited weight. **CHECKED** a diffuse example rules out relying on $3/2$ alone. A single insertion $\epsilon I_n/\sqrt n$ for $Z=0$, $0<\epsilon\le1$, has squared norm $\epsilon^2$ but costs at least $2\epsilon^{3/2}n^{1/4}/(3\cdot2^{3/2})$. At $b=2$ the cost is at most $\epsilon^2/2$. First reject off-diagonal block additions that fail positivity. A nonabelian estimate of the surviving terms is still missing.

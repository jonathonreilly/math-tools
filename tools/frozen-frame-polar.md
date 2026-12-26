---
name: Polar completion in frozen complementary frames
does: Compress a partially known scaled unitary to a smaller unitary with a quadratic error in the known blocks.
use_when: A search over completions would otherwise recompute moving kernels at every candidate.
kind: computation-to-proof
field: Certified matrix completion
status: proved
checked: CHECKED by Codex by tracing the compressed defect and rationalizing singular-value differences.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-maximum-number-of-mutually-unbiased-bases-in-dimension-six-September-24-2026/The-maximum-number-of-mutually-unbiased-bases-in-dimension-six-September-24-2026.pdf — §3.1–2, polar comparison (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-maximum-number-of-mutually-unbiased-bases-in-dimension-six-September-24-2026/build/sections/completion.tex#L126-L203)
found: 2026-12-26
---

## Statement

PROVED for block sizes $2+4$ and squared scale six. CHECKED general form. Let
$H=\begin{pmatrix}E&B\\ C&D\end{pmatrix}$ have block sizes $m+n$, $m<n$, and satisfy $H^*H=dI$, $d>0$. Fix matrices $B_0,C_0$ of the corresponding sizes, both of rank $m$. Let $K_B,K_C$ have orthonormal columns spanning $\ker B_0,\ker C_0^*$, respectively. Suppose
$\|B-B_0\|_F\le b$, $\|C-C_0\|_F\le c$, $\|E\|_{op}\le A$, $\sigma_{\min}(C_0)\ge s>0$.
If $q=b^2+(Ab+\sqrt d\,c)^2/s^2<d$, then $Y=K_C^*DK_B$ has a unitary polar factor $V$ of size $n-m$ and
$$
 \|Y-\sqrt d\,V\|_F\le\frac{q}{\sqrt d+\sqrt{d-q}}.
$$

## Why it works

With $P=I-K_CK_C^*$, the defect $dI-Y^*Y$ is the sum of Grams of $BK_B$ and $PDK_B$. Its trace is bounded by $q$ because
$C_0^*DK_B=-E^*(B-B_0)K_B-(C-C_0)^*DK_B$ and $\|PDK_B\|_F\le\|C_0^*DK_B\|_F/s$. Each defect eigenvalue $u$ lies in $[0,q]$. The singular-value loss is $u/(\sqrt d+\sqrt{d-u})$. Sum their squares using $\sum u^2\le q^2$.

## Limits

The centers need not be feasible, but the true matrix must obey exact column orthogonality. Near loss of frame rank the estimate deteriorates as $s^{-2}$. This covers the compressed block only. Recovering the entire matrix and checking entry magnitudes are additional obligations. I did not replay the floating-point cover.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no direct use. A positive transfer matrix does not satisfy scaled unitarity. Its individual link matrices are already small unitaries.
- Mutually unbiased bases in composite dimensions (2026-12-26). ARGUED try a larger fixed subblock to reduce the complementary search dimension. Reject seeds with $q\ge d$ or a prohibitively large remaining unitary cover.

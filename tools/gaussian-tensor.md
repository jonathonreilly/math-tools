---
name: Bounding a tensor power driven by one Gaussian vector
does: Control a shared rank-one perturbation on many copies by a geometric series in the tensor degree.
use_when: A Gaussian majorant has the same random direction on every tensor slot.
kind: bound
field: Gaussian analysis and symmetric tensors
status: proved
checked: Verified coefficients by normal ordering, the commutator recursion and the distinction between real and complex pairings (Codex, by hand)
source: OpenAI 238 [§8, bounding the Gaussian tensor average](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Routing-densities-and-representation-contraction-for-Thorp-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $g$ be a centered **real** Gaussian vector of dimension $m\ge1$ with covariance at most $\Gamma I$. For integer $r\ge1$ and $\beta\ge0$,

$$
 \left\|\mathbb E (I+\beta gg^\top/m)^{\otimes r}\right\|_{\rm op}
 \le\sum_{j=0}^r
 \left[\frac{\beta\Gamma}{m}\big(r+\sqrt{r(r+m)}\big)\right]^j .
$$

In particular the norm is at most two when the ratio is at most one half. Tensor slots can be entangled.

## Why it works

CHECKED. Diagonalize the covariance, then enlarge each variance to $\Gamma$. All expected monomials in this basis are nonnegative and monotone. A maximizing vector can be taken nonnegative and averaged over slot permutations, so work in symmetric degree $r$.

Let $a_i$ lower the occupation of mode $i$ by one with coefficient $\sqrt{n_i}$, $a_i^*$ its adjoint, $N$ total occupation, $A=\sum_i a_i^2,\ a(g)=\sum g_i a_i$. Aligning a basis vector with $g$ shows the coefficient of $\beta^j$ is $(a(g)^*)^j a(g)^j/(j!m^j)$ before averaging. CITED Gaussian pairing rule. If $l$ pairs are internal to the creators then $l$ are internal to the annihilators. The operator left is $(A^*)^l (N)_{j-2l} A^l$ with falling factorial. After division by $j!$ the number factor is $j!/((j-2l)!4^l(l!)^2)\le\binom j{2l}$.

CHECKED. On degree $u$, $[A,A^*]=4N+2mI$ gives $\|A|_u\|^2=\|A|_{u-2}\|^2+4(u-2)+2m\le u(u+m)$ for $u\ge2$, starting at zero on degrees zero and one. Thus each term costs at most $(\Gamma/m)^j\binom{j}{2l}r^{j-2l}[r(r+m)]^l$. Sum by the binomial theorem.

## Limits

CHECKED. For real Gaussians, dropping internal pairs already loses the trace-direction term in degree two. Treating shared directions as independent misses these terms. This is an operator bound and does not bound the full trace by two. I did not verify every large-size choice in the surrounding comparison.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, diagnostic only. A useful auxiliary-field bound would need positive domination in a common basis and a bounded covariance after gauge fixing. Test the dimensionless geometric ratio first. An increasing lowest-mode variance or a need for distinct noncommuting perturbations rules out this form.

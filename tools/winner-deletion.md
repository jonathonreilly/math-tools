---
name: A Gaussian winning margin from deleting a score
does: Bounds the mass of a winning cone from its centroid by comparing deletion loss to translated margin probabilities.
use_when: A Gaussian maximum is extremal under a quadratic budget and active score differences are independent.
kind: concentration
field: Gaussian geometry
status: proved
checked: Codex rederived both inequalities and verified the probability margins by exact rational enclosures
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-Propeller-Bound-in-Every-Dimension-September-24-2026/main.pdf §§2–3, The loss on removing one score, §5 and Appendix A for arithmetic
found: 2026-12-26
---

## Statement

**PROVED** in the extremal partition setting. Let $g$ be standard Gaussian in a real Euclidean space, $m\ge2$, $\sum z_j=0$, $C=\sum\|z_j\|^2>0$. Assume $z_i=\mathbb E[g1_{K_i}]$ for the winning regions $K_i$ of $X_j=z_j\cdot g$, that $\{z_i-z_j:j\ne i\}$ is independent for each $i$, and $\mathbb E\max_j v_j\cdot g\le\sqrt{C\sum_j\|v_j\|^2}$ for every list of $m-1$ vectors. With $r_i=\|z_i\|/\sqrt C,\ \alpha=m/(m-1),\ P_i=\Pr(K_i),\ q=\Phi^{-1}(P_i)$ for standard normal CDF $\Phi$ and density $\phi$,
\[
 C(1-\sqrt{1-\alpha r_i^2})
 \le\mathbb E(X_i-\max_{j\ne i}X_j)_+
 \le \alpha\phi(q)(qP_i+\phi(q)).
\]
In particular $P_i>\sqrt{C/2}\,r_i$ for a nonzero centroid.

## Why it works

**CHECKED.** Remaining scores recentered by $+z_i/(m-1)$ have energy $C-\alpha\|z_i\|^2$. Their expected maximum is unchanged, while the full expectation is $C$. For the reverse inequality solve $h\cdot(z_i-z_j)=1$ simultaneously. The event of winning by at least $u$ is $K_i+uh$. Its probability $p(u)$ has derivative $-h\cdot z_i=-1/\alpha$ at zero by summing these equations. **CITED** Ehrhard concavity gives $p(u)\le\Phi(q-u/(\alpha\phi(q)))$. Integration gives the upper bound. Dividing the factor $\phi(q)(qP_i+\phi(q))$ by $P_i^2$ gives one minus the conditional variance of a standard normal below $q$, hence strictly less than one. Rationalize the lower bound.

## Limits

The short-list inequality is needed for this lower-bound argument. At a minimal-cell maximizer of the sum of squared Gaussian first moments, merging implies strictly negative off-diagonal products. The Gram matrix is then a connected Laplacian, supplying independence. Prescribed cell volumes invalidate that merger argument.

**PROVED** in §3 for the putative extremizer with $C>9/(8\pi)$ and $m\ge5$. Rearrangement gives $0<r_i\le2/3$, $P_i\ge A r_i^2$ with $A=.929$ for $m=5$ and $.884$ for $m\ge6$. The margin argument gives $P_i>(.415+.15r_i)r_i$. In detail let $G(q)=\phi(q)(q\Phi(q)+\phi(q))/\Phi(q)^2$. It decreases because the truncated variance increases. For $U=q-Z$ conditional on $Z\le q$ with $Z$ standard normal, log-concavity of its survival function gives $\Pr(U>s+t)\le\Pr(U>s)\Pr(U>t)$ for $s,t\ge0$, hence $\operatorname{Var}(U)\le(\mathbb E U)^2$. The derivative of the variance in $q$ is $\phi(q)/\Phi(q)$ times this nonnegative difference. Meanwhile $P^2G(\Phi^{-1}P)$ increases for $P\le1/2$. Substitute $P_0=(.415+.15r)r$ in that product. It lies strictly below $r^2 [9/(8\pi)]/(1+\sqrt{1-r^2})$ on $0<r\le2/3$, contradicting the rationalized lower bound if $P_i\le P_0$.

**CHECKED.** [Rational audit](../work/propeller.py) and [output](../work/propeller-final.log) cover the two rearrangement minima, nine quantile bounds, ten interval margins and numerical elimination in §5. The proof of the dimension-three input remains **CITED**.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No immediate use. Weak-field Gaussian sectors would need an extremality inequality after removing a sector. Testing the identical free abelian construction would expose the missing interaction.
- Gaussian standard simplex problem (2026-12-26) — ARGUED, open as a transfer. Try a volume-preserving paired deletion in the small-correlation first variation. Unrestricted deletion itself changes the constraints.

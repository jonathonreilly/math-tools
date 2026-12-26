---
name: Propagation of a boundary overlap through temperature doubling
does: Control a new leading overlap and signed long pairings using one old overlap, a physical purity and a periodic residual ratio.
use_when: Boundary vectors change with temperature and their norms are too large to estimate directly.
kind: decay-and-gaps
field: Quantum spin chains
status: proved
checked: Codex checked the ratio, the sign argument and the zero-overlap endpoint. Numerical starting bounds not replayed.
source: OpenAI math, [§4, transfer between temperatures](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-boundary-field-gap-for-the-spin-one-Heisenberg-chain-September-24-2026/build/sections/boundary.tex), [§3, leading sign and ratios](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-boundary-field-gap-for-the-spin-one-Heisenberg-chain-September-24-2026/build/sections/periodic.tex#L307-L346), [§6, signed comparison](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-boundary-field-gap-for-the-spin-one-Heisenberg-chain-September-24-2026/build/sections/conclusion.tex)
found: 2026-12-22
---

## Statement

**PROVED · One step.** Index two temperatures by $i=0,1$, with inverse temperatures $b,2b$. For compact self-adjoint $X_i$ with simple strictly dominant eigenvalue $\lambda_i>0$, projection $P_i$, and boundary vector $v_i$, let
$$
 B_i(l)=\langle v_i,(|X_i|/\lambda_i)^l v_i\rangle,\quad c_i=\|P_iv_i\|^2,\quad e_i(l)=1-c_i/B_i(l).
$$
Take even $2\le k<m$, with the four $B$'s positive. Put $Y_i(l)=\lambda_i^lB_i(l)$, $A(l)=Y_1(l)/Y_0(l)^2$, $r=\lambda_1/\lambda_0^2$. Assume $r\le1,\ A(k)\le1,\ A(m)\ge t>0,\ e_0(k)\le e<1$. If
$\|X_1(I-P_1)\|^{m-k}/\lambda_1^{m-k}\le q<1$, then
$$
 e_1(m)\le E=\frac q{1-q}\left(\frac1{t(1-e)^2}-1\right).
$$
For $E<1$ the new overlap is positive and $A(2m)\ge t r^m(1-E)$ (with the same definitions at $2m$). At either temperature, if a commuting unitary $U_i$ fixes the leading line pointwise, for **every integer** $l\ge m$
$$
 |\lambda_i^{-l}\langle v_i,X_i^l U_i v_i\rangle-c_i|\le B_i(m)-c_i .
$$

## Why it works

**CHECKED.** Apply $B_1(m)-c_1\le q(B_1(k)-c_1)$ before dividing. Thus $(1-q)e_1(m)\le q(B_1(k)/B_1(m)-1)$. The ratio equals $r^{m-k}A(k)B_0(k)^2/[A(m)B_0(m)^2]$. Use $B_0(m)\ge c_0$. The formula at $2m$ follows by reversing the ratio and using monotonicity of the old moment. For the signed estimate use the spectral theorem on the complement and the contraction of $U_i$ there. No new overlap occurs in a denominator.

**PROVED · Source of the hypotheses.** Purities are at most one for a Gibbs family. Taking large even roots of the corresponding periodic inequalities gives $r\le1$. Positive odd periodic traces exclude a negative leading eigenvalue. In the real spin representation the three conjugate half-turns have the same sign on the line, and two multiply to the third, forcing sign $+1$.

## Limits

**CHECKED.** If $c_1=0$, the residual inequality forces $B_1(k)/B_1(m)\ge1/q$ for $q>0$, exactly preventing a spurious conclusion $E<1$. As $q\to1$ the price diverges. The physical purity update needs a lower bound on $r^m$ too. A nontrivial character on the leading line changes the signed main term.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as a boundary comparison.** Try a smeared gauge-invariant boundary state and a commuting seam. First check whether the required complementary spectral ratio at the new geometry already assumes the desired finite-volume suppression. This is downstream if so. One pairing misses states orthogonal to the boundary vector.
- **ARGUED · Higher integer-spin Haldane problem with pinned ends (2026-12-22), untested.** Test parity and the leading character first, then the finite seed. A sign on the leading line defeats the positive main term.

---
name: Realizing strip potentials by monotone momentum primitives
does: Embeds a powered holomorphic strip domain in a scaled polar product with sharp asymptotic momentum cost.
use_when: A sum of planar densities supplies a symplectic form and slice endpoints move toward singular tips.
kind: construction
field: Symplectic convexity
status: proved
checked: Codex checked the differential-form sign, the moving endpoint integral and the rescaling by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Symplectic-Balls-in-Symmetric-Polar-Products-September-22-2026/paper.pdf §§3–5, uniform slice estimate and phase-space realization
found: 2026-12-26
---

## Statement

**PROVED.** For the disk map $F(w)=(8/\pi^2)\sum_{j\ge0}(-1)^jw^{2j+1}/(2j+1)^2$ let $D=F(\mathbb D)$ and $g=F^{-1}$. For integers $k\ge2$ set
\[
 J_k(v,t)=\int_0^v |(g^k)'(h+it)|^2\,dh .
\]
Uniformly on $v+it\in D$, $|J_k|/k\le(\pi/4)|g(v+it)|^{2k}+\epsilon_k$ for some $\epsilon_k\downarrow0$ (take a tail supremum).

For fixed spanning real rows $b_j$, $1\le j\le m$, $n\ge2$, put $K=\{x:|b_jx|\le1\}$ with all rows imposed. On $z=u+ix$ with each $b_j z\in D$ and $\tau=\sum_j |g(b_j z)|^{2k}<1$ take the form $dd^c(|z|^2+\tau)$ as in [vanishing-ball](vanishing-ball.md). Then
\[
 q=x,\qquad p=-u-\sum_j J_k(b_j u,b_jx)b_j^{\mathsf T}
\]
is a symplectic embedding into $\operatorname{int}K\times S_k\operatorname{int} K^\circ$ with $S_k=C_K+k(\pi/4+m\epsilon_k)$ for a fixed sufficiently large $C_K$.

## Why it works

Only $\partial_v J_k$ survives wedging with $dt$. At fixed $x$, momentum differences dotted with $\Delta u$ are $\le-|\Delta u|^2$ by monotonicity on the whole horizontal slice, giving global injectivity. The polar gauge of each signed row is at most one. The flat term is bounded because the lens is bounded and the rows span.

For $v>0$, use radius $r=|g|$ and $A=\partial_\theta\Im F(re^{i\theta})$. Then $J_k/k=k\int r^{2k-1}dr/A$ from the imaginary axis radius to the endpoint. The constant $\pi/2$ in $1/A$ gives the leading bound. With $T(r)=\Im F(ir)$ and angular distance $s$ to a tip, the lens formula gives $1/A-\pi/2\lesssim(1-r)/s$ and $T(r)-|t|\lesssim s^2/(1-r)$. Above a fixed $r_*>1/2$, let $a$ be the larger of $r_*$ and the starting radius. The excess costs at most an absolute constant times
\[
 (\inf_{r\ge r_*} T'(r))^{-1/2}
 k\int_a^1 r^{2k-1}\sqrt{(1-r)/(r-a)}\,dr .
\]
**CHECKED.** With $H=k(1-a)$ and $y=k(1-r)$ the integral including $k$ is bounded by $1+\pi H e^{-H/2}/2\le1+\pi/e$ by splitting at $H/2$. The infimum tends to infinity. Choose $r_*$ first, then kill the interior error $O_{r_*}(k r_*^{2k-2})$.

## Limits

Fix the rows before $k$. Dividing momentum by $S_k$ requires enlarging the source coordinates by $\sqrt{S_k}$, giving limiting capacity $4$. Polar approximation then treats general symmetric bodies. Nonsqueezing for the reverse bound is **CITED**. I did not check the cited packing theorem.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. The signed sum of linear rows does not capture a nonabelian Gauss constraint.
- Viterbo volume inequality (2026-12-26) — **ARGUED, untested beyond polar products.** Look for uniform primitives on asymmetric slices. A leading term depending on the number of facets loses the sharp limit.


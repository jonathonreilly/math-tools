---
name: Reflected Fourier pairs in a first-order spectral cutoff
does: Gain a fifth power of inverse cutoff in a squared singular value by pairing discarded modes and bounding the unpaired strip.
use_when: A two-component first-order symbol is odd, the potential is off diagonal, and the Fourier coefficients decay along coordinate lines.
kind: bound
field: Spectral approximation of two-dimensional Weyl operators
status: conditional
checked: CHECKED here by hand for fixed coefficients. Lean checked the pair algebra, inversion identity, index exchange and strip localization. The spectral and summability arguments are not formalized.
source: https://hexagonmath.org/2612.09674v1 §7 for the two cutoffs and numerics, §9 for the authors’ qualification. The proof below is a separate derivation.
found: 2026-12-29
---

## Statement

ARGUED in the paper at leading order under decay assumptions. The paper only tests fifth order numerically. CHECKED by hand here under the following explicit hypotheses, without using the cited wall asymptotic.

On the $2\pi$-periodic two-torus use $D=D_0+V$, $D_0(n)=n_1+i n_2$, $V$ scalar multiplication. Write
$$H=\begin{pmatrix}0&D^*\\D&0\end{pmatrix}=H_0+B,\qquad
B=\begin{pmatrix}0&\bar V\\V&0\end{pmatrix},\qquad
\|B_n\|\le\frac{C}{(1+|n|_\infty)(1+|n_1|)(1+|n_2|)}$$
for the Fourier coefficients of the multiplication operator's matrix function. Let $P=P_K$ retain $|n|_\infty\le K$, $Q=I-P$, with integer $K\to\infty$. If $\lambda>0$ is a simple eigenvalue of $D^*D$, there is exactly one eigenvalue $\nu_K$ of $(PDP)^*(PDP)$ on the cutoff space in a sufficiently small fixed neighborhood of $\lambda$ for large $K$, and
$$|\nu_K-\lambda|=O(K^{-5}).$$

This covers a real zero-mean field strength constant on a fixed finite grid of axis-aligned rectangles in transverse gauge. Each rectangle's Fourier integral factors, giving $|\widehat F_n|\lesssim(1+|n_1|)^{-1}(1+|n_2|)^{-1}$. The transverse potential has multiplier $-i n^\perp/|n|^2$ for $n\ne0$, giving the extra power. A constant potential, fixed boundary momentum shift or fixed charge is harmless.

## Why it works

**1. Derive the tails.** Let $\theta=\sqrt\lambda$, $\psi$ a normalized right singular vector and $z=(\psi,D\psi/\theta)/\sqrt2$, so $Hz=\theta z$. Double $P,Q$ on the two components. Norms of sequences here are Fourier sequence norms. On a square shell $|n|_\infty=j$ the sum of $\|B_n\|^2$ is $O(j^{-4})$ by summing the other coordinate's inverse square. Hence
$$\|Q_K B\|_2=O(K^{-3/2}),\qquad \|Q_K B\|_1=O(K^{-1/2}).$$
The latter follows by Cauchy–Schwarz on dyadic annuli of $O(j^2)$ points, so $B$ is bounded in position space. For $w=Bz$ the equation gives $\|Q_K z\|_2\lesssim K^{-1}\|Q_K w\|_2$, initially $O(K^{-1})$ for the left side. Split the convolution at $K/2$ in either input. Young's inequality gives
$$\|Q_K w\|_2\le\|B\|_1\|Q_{K/2}z\|_2+\|Q_{K/2}B\|_1\|z\|_2=O(K^{-1/2}).$$
Thus $\|Q_K z\|_2=O(K^{-3/2})$, so $z\in\ell^1$ by the same dyadic count. Now use $\|Q_{K/2}B\|_2\|z\|_1$ in the second term. This gives
$$\|Q_K w\|_2=O(K^{-3/2}),\quad \|Q_K z\|_2=O(K^{-5/2}),\quad
\sum_m(1+|m|)|z_m|<\infty.$$
Indeed the last sum on an annulus of radius $j$ costs $O(j^2 j^{-5/2})$ for dyadic $j$.

**2. Isolate the only possible fourth-order term.** The residual $(PHP-\theta)Pz=-PBQz$ has norm $O(K^{-5/2})$. By self-adjointness the Rayleigh numerator at $Pz$ equals $\langle Qz,(H-\theta)Qz\rangle$. The $B$ part costs $O(K^{-5})$. For each discarded mode use $z_n=-(H_0(n)-\theta)^{-1}w_n$. Replacing this inverse in the resulting quadratic form by $M(n)=H_0(n)/|n|^2$ costs $O(K^{-2})\|Q_Kw\|_2^2=O(K^{-5})$. It remains to bound
$$\sum_{|n|_\infty>K} w_n^*M(n)w_n.$$
In both copies of $w$ keep just $BP_{\lfloor K/4\rfloor}z$. The error in each copy has norm $O(K^{-5/2})$, and on the discarded modes the untouched factor is $O(K^{-3/2})$ in norm. Since $\|M(n)\|\le1/K$, this costs $O(K^{-5})$ as well.

**3. Pair modes for each pair of low indices.** For $|m|_\infty,|l|_\infty\le K/4$ the remaining matrix between $z_m^*$ and $z_l$ is
$$T_{ml}=\sum_{|n|_\infty>K}B_{m-n}M(n)B_{n-l}.$$
The adjoint relation $B_j^*=B_{-j}$ gives the first factor. Reflect $n$ to $p=m+l-n$. This exchanges the outer indices. For three scalar off-diagonal two-by-two matrices one has $ACD=DCA$ by multiplication. Hence if both modes are outside, the two summands combine with middle matrix $M(n)+M(p)$. Its norm is
$$\left|\frac n{|n|^2}+\frac p{|p|^2}\right|=\frac{|m+l|}{|n||p|},$$
where undecorated lengths are Euclidean. Cauchy–Schwarz on the two translated outer sequences costs $O(K^{-3})$ since each index has max norm above $3K/4$. This part is $O(|m+l|K^{-5})$.

**4. Pay for the unpaired strip.** If $p$ is inside, some coordinate satisfies $K<|n_i|\le K+|m+l|_\infty$. On each such line both translated indices have $i$-coordinate larger than $3K/4$ in modulus. Each sequence has squared sum $O(K^{-4})$ along the line by the hypothesis on $B$. Thus the product costs $O(K^{-4})$ per line before multiplying by $1/K$. There are at most $4|m+l|_\infty$ lines. This proves the same bound for the unpaired part. Summing against $|z_m||z_l|$ uses just the finite first absolute moment from step 1.

**5. Return to the singular value.** The residual produces a nearby Ritz value. Bounded eigenvalues of $PHP$ have unit eigenvectors uniformly bounded in the graph norm of $H_0$, since $P$ commutes with $H_0$ and $B$ is bounded. Fourier tail control makes these precompact in $L^2$. Testing against finite Fourier vectors identifies every subsequential limit. Simplicity rules out two orthogonal eigenvectors in a closed interval isolating $\theta$. All other eigenvalues stay at distance at least some $\delta>0$ from $\theta$. Their absolute contribution to the Rayleigh numerator is at most $\delta^{-1}$ times squared residual, hence $O(K^{-5})$. The nearby weight tends to one. The positive Ritz value therefore differs from $\theta$ by $O(K^{-5})$, and squaring gives the assertion.

## Limits

This is an upper rate, with no nonzero leading coefficient or uniformity in the grid, field size or spectral separation. The argument uses a reflection depending on both low indices. Reflection about zero alone does not exchange the two outer factors. The scalar block identity can fail for matrix-valued potentials.

[Reflection.lean](../work/2026-12-27/b01/Reflection.lean) and its axiom report cover the commuting-entry calculation, the polynomial identity after clearing the inversion denominators, the integer index and strip implications and the unequal color entries below. Treat the analytic argument as a hand check awaiting independent review. The [general block estimate](first-order-cutoff.md) uses only tail assumptions and gives one less power.

## Tried on

- Yang–Mills (2026-12-29) · CHECKED obstruction to this transfer. For off-diagonal blocks with color matrices, use $\sigma_1$ in both off-diagonal positions of the first matrix, $\sigma_3$ in the last, and $I$ in the middle, with the usual Pauli matrices. The products $\sigma_1\sigma_3$ and $\sigma_3\sigma_1$ have upper right entries $-1$ and $1$. Multiplying both generators by $i$ preserves the obstruction. This tests the algebra, without asserting such a Wilson slab. A replacement would have to estimate the commutator, sum a whole trace and control constants through refinement. No direct gap bound.

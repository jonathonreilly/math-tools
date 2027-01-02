---
name: Separating cell averaging from reconstruction in a Fourier action
does: Isolate the local coupling shift from a profile change and control the remainder by a discrete gradient.
use_when: A coarse flux record has multiple continuous completions and a quadratic Fourier energy with a singular low mode.
kind: comparison
field: Two-dimensional Abelian lattice fields
status: proved
checked: CHECKED the zero-alias expansion, Parseval constants, gradient bound and recovery shift by hand. The determinant input is cited. No grid constants certified.
source: https://hexagonmath.org/2612.09674v1 §§2–5 and §9, scope and status
found: 2026-12-29
---

## Statement

PROVED given a CITED determinant formula. On a unit two-torus use $N^2$ square cells, $a=1/N$, real angles $\varphi_{ij}$ of sum zero, periodic indices, and real bounded-variation profiles $w$ on $[0,1]$ of integral one. In cell $(i,j)$ set $F=N^2\varphi_{ij}w(Nx-i)w(Ny-j)$. For Fourier coefficients in cycles per unit length consider
$$L_w=-g\sum_{k\ne0}|F_k|^2/|k|^2,\qquad g>0.$$
This is the paper's log determinant modulus ratio at $g=50/(16\pi^3)$. Define $W(t)=\int_0^1w(s)e^{-2\pi its}ds$,
$$G_w(z)=\sum_{m\in\mathbb Z^2}\frac{|W(z_1+m_1)W(z_2+m_2)|^2}{|z+m|^2},\quad
c_w=-4\pi^2\left(\int s^2w-(\int sw)^2\right)+\sum_{m\ne0}\frac{|W(m_1)W(m_2)|^2}{|m|^2}.$$
Write $\delta$ for profile 1 minus profile 2. Then $B=\sup_{0\ne z\in[-1/2,1/2]^2}|\delta G(z)-\delta c|/|z|^2<\infty$ and
$$|\delta L+g\delta c\sum\varphi^2|\le(gB/16)\sum_{ij,\mu}|\varphi_{(i,j)+e_\mu}-\varphi_{ij}|^2,$$
where the difference advances the cell index by one in direction $\mu$.

For cell integrals of a fixed real zero-mean trigonometric polynomial $F_*$, $L_w-L[F_*]=-g(c_w-\pi^2/3)a^2\int F_*^2+O(a^4)$.

## Why it works

CHECKED. Grouping modes $k=p+Nm$ gives $L_w=-gN^{-2}\sum_{p\ne0}|\widehat\varphi(p)|^2G_w(p/N)$ with unnormalized discrete transform. The zero alias yields $|z|^{-2}-4\pi^2\operatorname{Var}_w(s)+O(|z|^2)$. Bounded variation of $s^jw$ for $j\le2$ ensures uniform summability of two derivatives of the remaining terms. Evenness kills the linear term. Parseval and $4\sin^2(\pi t)\ge16t^2$ for $|t|\le1/2$ give the loss. Exact cell measurement adds the squared sinc factor $1-\pi^2|z|^2/3+O(|z|^4)$.

With instead a Gaussian action $\beta\sum\varphi^2/2-L_w$, $\beta=1/(e^2a^2)$, profile change at low frequency shifts $1/e^2$ by $2g\delta c\,a^2$. The pole improvement therefore uses $c_w=0$, recovery uses $c_w=\pi^2/3$.

## Limits

The supremum cannot be certified by a grid maximum alone. Smooth fixed-field convergence gives no uniform bound on the rough ensemble. The Gaussian mass is tied to the fermion determinant. The paper does not cover four-dimensional SU(2).

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Worth trying as a test of matching two blocked actions. Subtract the local coupling shift at the same cutoff and inspect the residual on a transverse alternating mode, then on noncommuting plaquettes. CHECKED. On an even two-torus $\varphi_{ij}=(-1)^{i+j}$ has gradient energy eight times its squared norm, so smooth-field suppression alone fails. A Wilson application would need the connected difference of residual expectations on the two volumes, including nonabelian terms. Open only as a comparison strategy.

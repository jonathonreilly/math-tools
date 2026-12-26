---
name: A logarithmic electric cutoff with full trace error
does: Bound the trace loss from projecting every transfer step using one averaged complex rotation of a single link.
use_when: Positive transfer powers are available but summing absolute errors over histories is prohibitive.
kind: comparison
field: Lattice gauge theory and harmonic analysis
status: claimed
checked: CHECKED hand derivation here. Uses standard compact group spectral theory. No Lean formalization of the trace estimate.
source: https://hexagonmath.org/2612.08251v1 §7 positive finite-mode transfer motivates the question. The SU(2) estimate below is derived here, outside the Bell paper.
found: 2026-12-26
---

## Statement

**CHECKED here.** Pure SU(2) Wilson action with weight $\exp(\beta(\mathrm{tr}(g)/2-1))$, $\beta\ge0$, Haar probability, spatial side $m\ge3$, periodic time $n\ge3$. On the spatial link Hilbert space let $W$ multiply by the product of spatial plaquette weights. Let $K$ be the product of temporal single-link convolution operators followed by orthogonal projection onto gauge invariants. Use the positive transfer $T=K^{1/2}WK^{1/2}$. For integer $N\ge1$ let $P$ retain Peter–Weyl labels $\ell=0,\ldots,N-1$ (spin $\ell/2$) on **every** spatial link. Put $Z=\mathrm{Tr}(T^n)$ and $Z^{[N]}=\mathrm{Tr}((PTP)^n)$. For every $s>0$,
$$0\le1-Z^{[N]}/Z\le3m^3 n (N+1)\exp(\beta(\cosh s-1)-sN)=:\eta.$$
The compressed matrix has size at most $(\sum_{j=1}^N j^2)^{3m^3}$. This is a bound for the full untwisted partition function. It keeps coherences between retained labels.

## Why it works

**CHECKED.** The character expansion of the single-link exponential has nonnegative coefficients by expanding in tensor powers of the fundamental character. Central convolution commutes with the gauge projection. Its trace is finite since the sum of coefficient times dimension is the value at the identity. These uses of Peter–Weyl decomposition and character orthogonality are CITED standard facts. Expanding the trace of $(KW)^n$ as a cyclic integral inserts independent temporal gauge variables at each step, exactly the original plaquette product.

1. On one link average left translation by conjugates of $\operatorname{diag}(e^{it},e^{-it})$, obtaining $R_t$. It commutes with $K$ by centrality and left/right invariance. The normalized trace $\mathrm{Tr}(R_t T^n)/Z$ equals $\mathrm{Tr}(R_t(KW)^n)/Z$ by cyclicity. On the real axis it is $\sum_\ell p_\ell\chi_\ell(t)/(\ell+1)$ with $p_\ell=\mathrm{Tr}(P_{\ell,\mathrm{link}}T^n)/Z$ probabilities. In the cyclic integral $R_t$ rotates the chosen argument of **one temporal kernel**, leaving $W$ alone. Exactly one plaquette factor changes. Its half-trace is $a\cos t+b\sin t$ with real $a,b$ and $|a|\le1$. At $t=is$ the ratio of moduli to the original is $\exp(\beta a(\cosh s-1))\le\exp(\beta(\cosh s-1))$.
2. The integral is entire periodic in $t$ by compactness. Its Fourier coefficients decay exponentially at every fixed rate by contour shift. On the real axis the coefficients are nonnegative sums from $\chi_\ell(t)=\sum_{j=0}^\ell e^{i(\ell-2j)t}$. Hence at $is$ the character series can be regrouped by nonnegativity. The multiplier $\sinh((\ell+1)s)/((\ell+1)\sinh s)$ increases with $\ell$ and at $N$ is at least $e^{Ns}/(N+1)$. This bounds the one-link tail. Commuting link projections give $1-P\le\sum_e(1-P_{<N,e})$.
3. Set $B=T^{1/2}PT^{1/2}\le T$. Its nonzero spectrum equals that of $PTP$. Min–max gives the upper trace bound. In a $T$ eigenbasis $(u_i,\lambda_i)$ put $q_i=\langle u_i,Pu_i\rangle$. Jensen on each spectral measure gives
$$\mathrm{Tr}(B^n)\ge\sum_i\lambda_i^n q_i^n
\ge Z-n\,\mathrm{Tr}((1-P)T^n).$$
This is the step permitting compression at every time with no independence assumption.

## Limits

Using the spatially split transfer instead would rotate spatial half-weights too. Positivity here means operator positivity, with no claim of pointwise positivity after truncation. Neither a dimension-free simulation nor an estimate on the retained low spectrum follows. The lane's gap-vir-down-e1-astra62 treats cutoff errors for response observables. This calculation controls a different object.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED cutoff test worked. Choose $N=\lceil\beta+6\log D\rceil$, $s=1$ for both cubic volumes. Since $\cosh(1)-1<1$, $\eta_D\le3(N+1)/D^2$, $\eta_{2D}=16\eta_D$. When both are below one,
$$\log(1-\eta_{2D})\le\Phi_D-\Phi_D^{[N]}\le-16\log(1-\eta_D).$$
Here $\Phi_D^{[N]}$ uses the two compressed traces. Hence the error vanishes for $\beta=O(\log D)$. The same rotation on U(1) gives a tail using $\cosh(ks)$ for charges $\pm k$. The truncation cannot alone distinguish the massless case. Any gap argument must bound the retained trace defect with slack.

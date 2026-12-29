---
name: Label purity, local principal minors and reversible redraws
does: Controls a doubled trace by conditional overlaps or by sector weights and neighboring minors even for complex fillings.
use_when: A local change of cut states is analyzable but their full pair distribution is inaccessible.
kind: comparison
field: Transfer operators and conditional probability
status: conditional
checked: Codex rederived the label and redraw bounds and extended them to complex sectors. Lean checked planar projector algebra and scalar budgets.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dky-turaev-viro-link-complements.html §5, DU 2.4 motivates complete fillings. Extension here of the 2026-12-24 entry, which cites https://github.com/nihilist-narwhal/yang-mills/blob/89789ccddce611f1d4f8fb92f65bbecbbb62f37c/codex/research/241-bridge.md and 242-records.md §§3–5, 22 December library entry label-purity. https://doi.org/10.5281/zenodo.25552433 Thms. 2–3 for the exchange setting. Scan §10 for the redraw extension.
found: 2026-12-28
---

## Statement

**CHECKED** label and redraw comparison, retaining the earlier entry's nonnegative case. Take a probability law $r$ on a standard Borel input space and a measurable family of unit vectors $u_x$ in a separable complex Hilbert space. Put $F_x=u_xu_x^*$, $\rho=\mathbb E F_X$, $k(x,y)=|\langle u_x,u_y\rangle|^2$ and $R=\operatorname{Tr}\rho^2=\mathbb E_{r\otimes r} k>0$. For finite labels $I$ with masses $r_i>0$, let $\rho_i=\mathbb E[F_X\mid I=i]$, $q=k(r\otimes r)/R$ and $H_I=\sum_i q(I=I'=i)/r_i$. Then
$$
R H_I=\sum_i r_i\operatorname{Tr}\rho_i^2
=1-\mathbb E\|F_X-\rho_{I(X)}\|_{\rm HS}^2 .
$$
For a stationary reversible step $X\to X'$ with law $r$ at each end and scalar Poincaré gap $\lambda>0$ on the real coordinates of $F$, one has $1-R\le\mathbb E[1-k(X,X')]/\lambda$. Here the gap is the ratio lower bound for half the mean square change over variance.

In particular, for conditional probability densities $p_x$ on a standard Borel output space against a common sigma-finite measure take $u_x=\sqrt{p_x}$. Then $R$ is the Hellinger affinity of two independent input-output pairs with their output-swapped law. For the equal mixture of two conditional redraws of $X$ given $B_i(X)$, $i=1,2$, assume maximal correlation $c<1$ between the two retained sigma fields, on centered square-integrable functions. One can take $\lambda=(1-c)/2$ and
$$
1-R\le\frac{4}{1-c}\sum_{i=1}^2
\mathbb E\,{\rm TV}\big(p_X,\mathbb E[p_X\mid B_i]\big),
$$
where TV is half the integrated absolute difference.

**CHECKED** extension to signed or complex fillings. Let $A\ge0$ be trace class with trace one on a separable Hilbert space. Take a complete orthonormal basis in which $A$ is block diagonal by sectors $s$. Omit zero diagonal entries. Put $p_i=A_{ii}$, $w_s=\sum_{i\in s}p_i$, $\pi_i=p_i/w_s$ in each occupied sector. Choose any reversible Markov matrix $K_s$ on that sector with stationary law $\pi$ and Poincaré constant $C_s$ in the convention $\operatorname{Var}_\pi f\le(C_s/2)\sum_{ij}\pi_i K_{ij}|f_i-f_j|^2$. Write
$$
D_s=\sum_{i,j\in s}\pi_i K_{ij}
\frac{p_i p_j-|A_{ij}|^2}{p_i p_j}.
$$
Then
$$
1-\sum_s w_s^2\ \le\ 1-\operatorname{Tr}A^2
\ \le\ 1-\sum_s w_s^2+\sum_s w_s^2\min(1,C_sD_s).
$$
A singleton costs zero. Use the trivial bound one inside any sector lacking a comparison. Multiplying $A$ by a positive constant before computing the local fractions has no effect.

## Why it works

Independence within labels gives the first identity. A refinement $J$ increases $RH_I$ by $\mathbb E\|\rho_{J}-\rho_I\|_{\rm HS}^2$. For general vectors $\|F_x-F_y\|_{\rm HS}^2=2(1-k(x,y))$. Summing scalar Poincaré over coordinates gives the reversible inequality. For two redraws, the map adding two centered functions of the respective records has squared norm at most $1+c$. Multiplication by its adjoint gives the sum of the two conditional projections, hence the gap. In the density case the overlap is the squared affinity. For each record bound the conditional variance by the error from predicting the projector onto $\sqrt{\mathbb E[p_X\mid B_i]}$. Twice one minus squared affinity is at most four times TV, yielding the displayed constant.

Set $u_i=A^{1/2}e_i/\sqrt{p_i}$ and $P_i=u_i u_i^*$. Positivity ensures zero-diagonal rows vanish. Within a sector $\sum\pi_i P_i=A_s/w_s$. The squared Hilbert–Schmidt distance of $P_i,P_j$ is twice the displayed fraction, including for complex phases. Their Hilbert-space variance is $1-\operatorname{Tr}(A_s/w_s)^2$. Apply the scalar inequality coordinatewise and sum, then use block orthogonality. This also proves the lower bound. The vectors need never be computed.

**CHECKED** alternative with no global Poincaré assertion. Route each ordered pair in one sector along a finite path of available edges. For an edge $e$ write $d_e$ for its determinant fraction and choose $\ell_e>0$. Replace $C_sD_s$ by
$$
\sum_{ij}\pi_i\pi_j
\left(\sum_{e\in\gamma_{ij}}\ell_e\right)
\left(\sum_{e\in\gamma_{ij}}d_e/\ell_e\right).
$$
Telescope $P_i-P_j$ and use weighted Cauchy–Schwarz. Taking the direct complete graph with $K_{ij}=\pi_j$ simply returns the identity. The point is to use only short changes of the boundary labels.

## Limits

**CHECKED** the TV shortcut fails for signed amplitudes. Two orthogonal vectors $(1,\pm1)/\sqrt2$ have the same pointwise squares. Their equal mixture loses half its purity. Common nonconstant readings give $c=1$, and gauge-only moves may have no gap for invariant coordinates. Without an actual block decomposition cross-sector entries invalidate the lower bound. The paper proves a filling formula, and supplies no comparison for Wilson transfer.

**CHECKED** a cheap local test without its comparison cost fails. Take $N\ge3$ unit vectors $(\cos(\pi j/N),\sin(\pi j/N))$ for $0\le j<N$ and their Gram matrix divided by $N$. The two nonzero eigenvalues are $1/2,1/2$ by the geometric series. Neighboring fractions on the cycle are $\sin^2(\pi/N)$ but the loss is $1/2$. For nearest-neighbor simple random walk the Poincaré constant is $1/(2\sin^2(\pi/N))$ by Fourier modes. The estimate is sharp. Small edge costs cannot hide a diverging comparison constant.

## Tried on

- Yang–Mills (2026-12-24, revisited 2026-12-28) — **CHECKED** for even $D$, symmetric pointwise nonnegative $M=T^{D/2}$ with finite nonzero Hilbert–Schmidt norm, take $L=M^2$ by composition, $r(dx)=L(x,x)dx/Z_D$ with diagonal defined by gluing, and $p_x(y)=M(x,y)^2/L(x,x)$ off null rows. Then $R=Z_{2D}/Z_D^2$ by tracing the four-cycle, and $q(dx,dx')=L(x,x')^2dx\,dx'/Z_{2D}$, with transverse sides fixed. Thus $\log H_I\le-\log R$. **ARGUED** test the retained winding readings for near-determinism before claiming a uniform redraw gap. **CITED** the earlier entry records an unmatched [finite experiment](https://github.com/nihilist-narwhal/yang-mills/blob/89789ccddce611f1d4f8fb92f65bbecbbb62f37c/codex/research/242-records.md#L21-L32). I did not rerun it and it gives no rigorous rejection on the refining sequence.

- Yang–Mills (2026-12-28) — **ARGUED, open and worth testing.** For each successive doubling of a $D^4$ torus at the same coupling take $A=T^D/\operatorname{Tr}T^D$ along the axis being doubled, with the other sides already at $D$ or $2D$. Assume positive transfer and exact rectangular trace identities. In an SU(2) spin-network basis use center electric flux as sector and retain all intertwiners. Try local plaquette recouplings within each sector. The first test is connectivity on the nonzero diagonal support. Contractible moves cannot change the mod-two winding class, which is why the sector price is separate. A lower price $1-\sum w_s^2>1/800$ on the first axis already vetoes the box. Test hidden multiplicity in the neutral block with [three singlet pairings](singlet-minors.md).

**CHECKED** if all four upper bounds are at most $1/1600$, put $R_j=\operatorname{Tr}A_j^2=Z_{j+1}/Z_j^2$. Then $\Phi=\sum_{j=0}^3 2^{3-j}(-\log R_j)\le15/1599<1/100$ by $-\log x\le(1-x)/x$. Conversely the first term costs at least $8(1-R_0)$. This deterministic implication provides no Wilson estimates. Try the same comparison on U(1) integer flows. A proof using only positivity, winding conservation and connectivity still lacks a selective quantitative input. See [the finite checks](../work/checks.md).

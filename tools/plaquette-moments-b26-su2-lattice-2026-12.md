---
name: Plaquette normalizers and marked transfer bounds
does: Charges an exponential tilt on specified faces to their one-link normalizers, also in transfer norm.
use_when: Spatial or temporal costs must survive projection or testing against an atypical state.
kind: bound
field: Lattice gauge theory
status: proved
checked: Codex checked the spectral order, trace rotation and extension to rectangular 4D by hand.
source: https://doi.org/10.5281/zenodo.25549767 §§3–4 Lemmas 1–2 and Theorem 3, extending the earlier library entry of the same name.
found: 2027-01-01
---

## Statement

PROVED for power costs in 3D with square spatial period at least three in the paper. CHECKED the following form. Use periodic SU(2) Wilson links with Haar base, integer sides at least three in four dimensions, $d_p=1-\operatorname{tr}U_p/2$, $\beta>0$. Let $c_b=2e^{-b} I_1(b)/b$, $c_0=1$. Put $C(t)=c_{(1-t)\beta}/c_\beta\le(1-t)^{-3/2}$ for $0\le t\le1$. For faces sharing a direction,
\[
 E e^{\sum_p t_p\beta d_p}\le\prod_p C(t_p).
\]
For a positive transfer with spatial weights split equally, omit projection or include it, and divide by its norm to get $Q$. Marking any temporal faces of one step gives $0\preceq Q_{\rm marked}\preceq Q\prod C(t_p)$ using the original normalization. For spatial marks on one section sharing a spatial direction,
\[
 \|Q^{1/2} e^{\sum_p t_p\beta d_p} Q^{1/2}\|\le\prod_p C(t_p).
\]
For arbitrary faces the expectation bound, and separately the spatial norm bound, use $\prod_p C(t_p/s_p)^{s_p}$, where $s_p$ is the sum of the two incident axis weights in a probability vector over available axes, $0<t_p\le s_p$ for marked faces. Use all four axes for the expectation and the three spatial ones for the spatial norm.

## Why it works

CHECKED. Central convolution $K_b$ with kernel $e^{-b(1-x\cdot y)}$ has eigenvalue $c_b I_j(b)/I_1(b)$ on dimension-$j$ matrix entries by integrating the character $\sin(j\theta)/\sin\theta$ against Haar. Each adjacent ratio $I_{h+1}/I_h$ is the mean of $z$ with weight $e^{bz}(1-z^2)^{h-1/2}$, by expanding the exponential and integrating. Its derivative is positive. Thus $K_b/c_b$ increases in operator order. Also $b^{3/2}c_b$ increases by substitution $v=b(1-z)$, leaving the integrand proportional to $e^{-v}\sqrt{v(2-v/b)_+}$. Tensor order survives the commuting Haar projection and sandwich by spatial weights. Taking the shared direction as time gives the expectation result by Schatten Hölder on the product of steps, then min–max on each individual trace power.

For spatial multiplication $M$, take trace powers of $M^{1/2}QM^{1/2}$ with the gauge projection. These insert the same marks at every time. The preceding expectation bound controls the ratio to the unmarked trace by the cost to this power. Take roots and let the period tend to infinity. The unprojected positive kernels have their top eigenvector invariant by simplicity, both with and without marks. The two placements of square roots have the same norm. For mixed axes use weighted Hölder, in the spatial case against $|Q^{1/2}f|^2$ with $\|f\|=1$.

## Limits

The comparison is in operator order, not pointwise. A hard cutoff cannot be substituted by differentiating a positive exponential bound coefficient by coefficient. Arbitrary frozen data lose the trace argument. On U(1) the ratios also increase and a power one works, with $c_b=e^{-b}I_0(b)$.

## Tried on

- Wilson boxes (2027-01-01), CHECKED. The derivative at zero gives $E\beta d_p\le3/2$. For mixed 4D marks uniform weights give $s_p=1/2$. For powers $r_p\ge1$ this gives $E\prod d_p^{r_p}\le\prod 2^{3/4}(4r_p/(e\beta))^{r_p}$ by taking $t_p=1/4$. Used for the rotation estimate and the winding obstruction. No gain in long-range decay follows from multiplying local costs.

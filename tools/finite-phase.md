---
name: Constant-one Fourier gain from separated quantiles
does: Improve the input exponent of a finite Fourier estimate without a multiplicative loss.
use_when: Many levels of separated real phases must be averaged, possibly with one large coefficient.
kind: bound
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by the quantile event, dominant coefficient estimate and a torsion countertest
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-uniform-Hilbert-transform-estimate-for-Lipschitz-directions-September-25-2026/main.pdf §4 finite Fourier gain and §5 Fourier-supported averaging
found: 2026-12-22
---

## Statement

**PROVED** Let $1\le d\le D$, $\Delta>0$, $4\le p<\infty$ and $\nu$ a probability on $\mathbb R$ with $\operatorname{supp}\widehat\nu\subset(-\Delta/4,\Delta/4)$ using $e^{-it\omega}$. In each coordinate $\xi$ of a finite-dimensional complex Hilbert space take real $\lambda_{i,\xi}$ pairwise $\Delta$-separated in $i$. Write $U_i(t)=\operatorname{diag}(e^{it\lambda_{i,\xi}})$ and
$1/r=1-(1+2^{-60}/\log(2D))/p$. Then
$$
 \big\|\textstyle\sum_i U_i(t)a_i\big\|_{L^p(\nu;\mathcal H)}
 \le(\sum_i\|a_i\|^r)^{1/r}.
$$

## Why it works

**PROVED** At four, only quadruples $|\lambda_i+\lambda_j-\lambda_k-\lambda_l|<\Delta/4$ survive. Any triple has at most one completion. Put $x_i\propto |a_i|^{4/3}$ with sum one. The fourth-moment majorant $Q=\sum(x_i x_j x_k x_l)^{3/4}$ over surviving tuples is the sum of geometric means of four subprobabilities obtained by omitting each factor in turn. Cauchy gives affinity at least $Q^2$ between the completed $(i,k,l)$ law from independent $(i,j,k)$ and the independent triple law, adding a cemetery state for missing mass.

**CHECKED** If $\max x_i\le1-\kappa$ choose the two $\kappa/4$ tail quantiles $a<b$ and a closed half $[e,h]$ of $[a,b]$ with mass $\ge(1-\kappa/2)/2$. On $i$ above or at $b$, $k$ below or at $a$, $l$ below or at $h$, completion forces $j$ strictly below $e$. The probability deficit is at least $g=\kappa^2(1-\kappa/2)/32$. Hence $Q^4\le1-g^2$. For $\kappa=2^{-10}$ this absorbs the $e^{2^{-60}}$ norm conversion. Otherwise divide by the dominant carrier. The remaining norm $b_0<1/64$ gives a zero-mean remainder with fourth moment $\le e^{2^{-60}}b_0^4$. Expansion costs at most $14b_0^2\le(8/3)b_0^{r_4}$ with $r_4$ the exponent at four. Interpolate with $\ell^1\to L^\infty$ and use Minkowski twice.

**PROVED** For crowded lists average over separated sublists of size at most $D$ with inclusion probabilities $\pi_i>0$. Divide retained coefficients by $\pi_i$ before averaging. Jensen then costs $\pi_i^{1-r}$ inside the $r$th power sum, canceled by preweighting by $\pi_i^{1-1/r}$.

## Limits

**CHECKED** Ordered real frequencies matter. Summing both characters of the order-two group at four gives $2^{3/4}$ on the left with unit coefficients, larger than $2^{1/r_4}$. No uniform gain on arbitrary finite groups follows. I did not verify the full tile decomposition and phase-motion errors.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), failed on center characters by the two-character test. A real-frequency average of torus weights would require separated frequencies, treatment of repeated weights, and a nonabelian input before iteration.

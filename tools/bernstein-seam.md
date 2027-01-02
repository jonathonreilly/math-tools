---
name: An information bound for positive counts on a Wilson time cut
does: Bound information from one or two opposite temporal layers and turn period distinguishability into a lower bound on the box defect.
use_when: Spin labels have positive transfer weights and an observed power expansion has nonnegative pointwise terms.
kind: concentration
field: SU(2) lattice gauge theory and orthogonal polynomials
status: conditional
checked: Codex derived the transfer and entropy argument by hand. Lean 4.37.1 checked finite algebra only. No independent review or Wilson gap proof.
source: https://arxiv.org/pdf/2612.37284 §4.1, Lemma 4.1 and Corollary 4.2, PDF pp. 35–36 for the multiplier. New application here. Compare library count-readout.md for a different expansion.
found: 2026-12-29
---

## Statement

CHECKED by hand, new application. Take a periodic four-dimensional SU(2) Wilson box with integer periods at least three, normalized Haar on each link, $\beta>0$ and weight $\exp[-\beta(1-x_p)]$ per geometric face, $x_p=\operatorname{Re}\operatorname{tr}(U_p)/2$. At one time step, given the links, draw independent counts
\[
 L_p\sim\operatorname{Pois}(\beta(1+x_p))
\]
for temporal faces crossing that step. A query rule sees only counts on distinct such faces, chosen from previous answers and independent private randomness. For at most $k$ queries let $P$ be its transcript law including choices and $R$ the law for the same rule given fresh independent $\operatorname{Pois}(2\beta)$ answers. With natural logarithms,
\[
 D_{\rm KL}(P\|R)\le 15k/(8\beta).
\]
In particular, for common spatial geometry, rule and coupling, the total variation distance of transcripts at **any two time lengths** is at most $\min(1,\sqrt{15k/(4\beta)})$. The same two bounds hold for queries split arbitrarily across **two antipodal steps** in each of two even periods, with $k$ the total number of queries. Thus advantage vanishes for $k=o(\beta)$ even with adaptive placement. The link variables themselves are hidden.

## Why it works

**Two descriptions of the same counts.** Set $t=(1+x)/2$, $w=e^{-2\beta}e^{2\beta t}$. Marking $L=l$ replaces $w$ by $e^{-2\beta}(2\beta)^l t^l/l!$. Under Haar, $t\sim\operatorname{Beta}(3/2,3/2)$. Put $a_l=\int t^l\,dg$. On spin-$n/2$ matrix coefficients convolution by $t^l/a_l$ has multiplier
\[
 b_n(l)=\prod_{i=0}^{n-1}\frac{l-i}{l+3+i}\quad(n\le l),\qquad b_n(l)=0\quad(n>l).
\]
This is the squared multiplier in [beta averaging](beta-hahn-grid.md). Independent check by characters. With $x=\cos\theta$ the Haar density is $2\sin^2\theta/\pi$ and $\chi_n=\sin((n+1)\theta)/\sin\theta$. Expanding $\cos^{2l}(\theta/2)$ gives $\int t^l\chi_n=4^{-l}[\binom{2l}{l-n}-\binom{2l}{l-n-2}]$ (invalid lower indices give zero). Divide by $(n+1)a_l$. The adjacent ratio $b_n(l-1)/b_n(l)=1-n(n+2)/(l(l+2))$ for $l\ge\max(n,1)$ proves monotonicity in $l$.

**Why conditioning works.** CITED · Schur orthogonality and Peter–Weyl give scalar action and the complete spin decomposition. On spatial-link functions write $T=M P_G C M$, where $M$ multiplies by the square root of all spatial weights, $P_G$ averages vertex gauges and $C$ is the tensor of time-face convolutions. Integrating the time links gives $P_G$, commuting with every central convolution and the spatial weights. The unmarked transfer is positive by the nonnegative multipliers and is Hilbert–Schmidt on the compact slice. With period $d\ge3$ all other steps leave the positive trace-class operator $T^{d-1}$. At the marked step every multiplier is nonnegative. Expanding there alone gives a sum with coefficients
\[
 c_{\mathbf n}=\operatorname{Tr}(T^{d-1}M P_G P_{\mathbf n}M)\ge0
\]
where $P_{\mathbf n}$ are the joint link spin projections. Positivity follows from commuting projections and trace pairing, without commuting $M$ through $P_{\mathbf n}$. The coefficients sum to a finite trace. Other observed counts in the layer only multiply each coefficient by further nonnegative scalars.

CHECKED · For antipodal steps set $A_{\mathbf n}=M P_G P_{\mathbf n}M$ and $B=T^{d/2-1}$. The joint coefficients are $\operatorname{Tr}(A_{\mathbf n}B A_{\mathbf m}B)=\|A_{\mathbf m}^{1/2}B A_{\mathbf n}^{1/2}\|_{HS}^2$. Their sum is finite since $B$ is Hilbert–Schmidt and the partial sums of the $A$ operators are uniformly bounded by $M^2$. The equal distances are essential to this square.

Thus for every possible past, the next count law $p$ divided by $q(l)\propto e^{-2\beta}(2\beta)^l a_l/l!$ is a nonnegative combination of the increasing $b_n(l)$. In the original link description $p$ is a mixture of Poissons of means at most $2\beta$, so $p/r$ is decreasing for $r=\operatorname{Pois}(2\beta)$. This double ordering uses both descriptions. It can fail for unshifted powers of $x$.

**Entropy.** For decreasing $s$ the first ordering gives $E_p s\le E_q s$. Pair indices $i<j$ and sum $(q_i p_j-p_i q_j)(s_i-s_j)\ge0$. Use $s=\log(p/r)$ to obtain
\[
 D(p\|r)+D(q\|p)\le D(q\|r).
\]
All three laws have full support. For each fixed history a positive mass of means at least $\beta$ bounds $\log(p/r)$ below by a constant minus $l\log2$, and the upper bound is $2\beta$. The same holds for $q$. Thus the sums converge.

Under $q$, draw one Haar element tilted by $w$, then a Poisson of mean $\lambda=\beta(1+x)$. Convexity and $\log z\le z-1$ give $D(q\|r)\le\mathbb E[(\lambda-2\beta)^2]/(2\beta)$. The variable $Y=\beta(1-x)$ has the rate-one gamma density of shape $3/2$ reweighted by the decreasing factor $\sqrt{(1-Y/(2\beta))_+}$. Consequently $\mathbb EY^2\le(3/2)(5/2)=15/4$. The entropy chain rule gives the claimed cost, including stopping by padding with identical dummy answers. Apply Pinsker and the triangle inequality for the two periods.

**CHECKED by hand · Relation to the box defect.** Freeze the other three periods, put $Z_d=\operatorname{Tr}T^d$, and compare $d$ to $2d$. For eigenvalues $\lambda_i$ put $p_i=\lambda_i^d/Z_d$ and $m=Z_{2d}/Z_d^2=\sum_i p_i^2$. Write $\delta_1,\delta_2$ for transcript distances in total variation with one or two marked steps respectively. Then
\[
 \delta_1\le 1-m,\qquad \delta_2^2\le 1-m \quad (d\text{ even for the second}).
\]
Indeed the full count configurations $l$ of a layer give positive marked operators $A_l$ summing to $T$. Write $A_l=\sqrt T E_l\sqrt T$ on the support. The form $\langle u,A_l v\rangle$ is bounded by $\|\sqrt T u\|\|\sqrt T v\|$, so it defines $E_l$ on the closure of the range, and these positive effects sum weakly to the identity. At one cut the law is obtained by applying the same stochastic matrix $\langle e_i,E_l e_i\rangle$ in the eigenbasis to $p$ and to $p'_i=p_i^2/m$. Both vectors dominate the common mass $p_i^2$.

At two cuts $\operatorname{Tr}(A_l T^{d/2-1}A_h T^{d/2-1})/Z_d$ equals the probability for $E_l\otimes\overline{E_h}$ on the unit vector $\sum_i\sqrt{p_i}\,e_i\otimes\overline{e_i}$. At doubled length use $p'$ instead. Their overlap $\sum_i p_i^{3/2}/\sqrt m$ is at least $\sqrt m$. For positive effects summing to identity, Cauchy applied effect by effect bounds the overlap by the classical affinity $F=\sum\sqrt{P_lQ_l}$ of the two outcome laws. Factoring $P_l-Q_l$ into the sum and difference of square roots gives $\mathrm{TV}^2\le1-F^2$. A common adaptive rule is postprocessing of the full outcomes, with the same labels for the two layers.

Successively double the four axes of a $D^4$ box. Each step $s$ has its own $m_s$ above and weight $w_s=8,4,2,1$ in that order. Telescoping gives
\[
 \Phi=16\log Z(D^4)-\log Z((2D)^4)=\sum_s w_s(-\log m_s).
\]
Every summand is nonnegative. At any one step of weight $w$, either $\delta_1\ge1/(100w)$ or $\delta_2\ge1/(10\sqrt w)$ forces $\Phi>1/100$, since $-\log(1-x)>x$ for $0<x<1$. The entropy bound requires at least $\beta/(37500w^2)$ or $\beta/(375w)$ counts, respectively, to reach these sufficient rejection thresholds. The converse fails even for a positive transfer. For $T=I_2$ all these period comparisons agree exactly, yet $-\log m=\log 2$.

**CHECKED by hand · Which spins have thermal weight?** In the positive joint spin law above normalize the trace coefficients times the unmarked convolution eigenvalues to total mass one. For any subset $S$ of one cut or two antipodal cuts and $s_e\ge0$,
\[
 E\prod_{e\in S}\frac{\sinh((n_e+1)s_e)}{(n_e+1)\sinh s_e}
 \le\exp\left(\beta\sum_{e\in S}(\cosh s_e-1)\right).
\]
Use the continuous value one at zero. For real angles $\theta_e$, multiply each selected plaquette holonomy by an independently conjugated $\operatorname{diag}(e^{i\theta_e},e^{-i\theta_e})$ and average the axes. Schur's lemma inserts the normalized character in the convolution. Continue to $\theta_e=-i s_e$. Both sides of the character expansion are entire in the angles. On the spin side $n_e\le L_e$ under the joint spin and mark law, and the link description gives every exponential moment of $\sum L_e$. On the compact integral side the real part of the modified half-trace is $x_e\cosh s_e$, so the absolute weight ratio is bounded by the displayed exponential.

In particular $E[n_e(n_e+2)]\le3\beta$ by second order expansion. The normalized hyperbolic character increases with $n$ by convexity of $\sinh$ on the positive axis and is at least $e^{ns}/(n+1)$ by its weight sum. Hence for any integer $h\ge1$,
\[
 \Pr(\forall e\in S:\ n_e\ge h)
 \le \big[(h+1)\exp(\beta(\cosh s-1)-hs)\big]^{|S|}.
\]
Take $s=\operatorname{arsinh}(h/\beta)$. This controls the marked convolution labels directly. The library's separate slice-spin-tail.md estimates Fourier loss for a boundary kernel. The high-spin examples of [the minimax test](flux-minimax.md) therefore carry vanishing total thermal mass as their minimum spin goes to infinity at fixed coupling. This leaves their exclusion from an approximately unbiased estimator possible. It does not control the small-spin winding weights.

## Limits

[Lean](../work/2026-12-23/b18/Seam.lean) checks the binomial numerator factor, adjacent multiplier order after clearing denominators, finite rational score comparison, Poisson square and last scalar budget. Log. Character analysis, passage to infinite laws, logarithms and the transfer argument are hand work. The result gives no estimate of unobserved modes. Observing a link, querying a third time layer or keeping signed tensor-power parities changes the experiment.

CHECKED control. For U(1) the circle Fourier multiplier is $\binom{2l}{l-|n|}/\binom{2l}l$ with adjacent ratio $1-n^2/l^2$. The same ordering works. For $\beta\ge1$ use $2\theta^2/\pi^2\le1-\cos\theta\le\theta^2/2$ on $[-\pi,\pi]$. The tilted normalizer is bounded below by a constant times $\beta^{-1/2}$ by restricting to $|\theta|\le1/\sqrt\beta$. The integral with $Y^2$ is at most a constant times $\beta^{-1/2}$ by Gaussian scaling. The entropy order is again $k/\beta$.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Worked as a falsifier. A fixed positive distinction of the $D$ and $2D$ time circles cannot come from $o(\beta)$ such counts on one cut alone. For example total variation at least $1/4$ needs $k\ge\beta/60$. For unequal separations check positivity of all mixed coefficients first. Already for rank-one projections onto $(1,1)$ and $(1,-2)$ and $T=\operatorname{diag}(1,3/5)$, the off-diagonal matrix elements of $T$ and $T^2$ have opposite signs. This abstract example defeats a positivity argument using only the transfer spectrum.

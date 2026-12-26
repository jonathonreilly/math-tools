---
name: Reserved ladder blocks for exact endpoint conditioning
does: Turns a hard endpoint constraint into a smooth weight on macroscopic variables while preserving a possibly discontinuous local output.
use_when: A lattice path must hit exact heights, but there is an unused gap between each pair of observed pieces.
kind: comparison
field: Probability and random geometry
status: proved
checked: CHECKED here by the lattice index, Fourier scaling, triangular substitution and weighted-limit calculation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Metric-measure-limits-of-subcritical-FK-and-spanning-tree-planar-maps-September-24-2026/main.pdf — Part I, §7, ladder local limit, randomized depth, exact resampling identity and macroscopic changes of density
found: 2026-12-22
---

## Statement

**PROVED** in the paper's inventory-word model. The following separates the reusable implications from the model-specific stability proof.

Take iid integer ladder pairs $(T,Y)$ with positive duration, $T+Y$ odd, and support containing $(1,0),(2,1),(2,-1),(3,0)$. Suppose that for $m\to\infty$ the sum of $m$ pairs, divided coordinatewise by $(m^2,m)$, converges in law to the density $g_1$ below. For $\sigma>0$, $|\rho|<1$, set
$$g_h(t,y)=\frac{h}{2\pi\sigma^2\sqrt{1-\rho^2}\,t^2}
 \exp\left(-\frac{h^2}{2\sigma^2t}-\frac{(y-\rho h)^2}{2\sigma^2(1-\rho^2)t}\right)$$
for $h,t>0$, extended by zero at $t\le0$. Draw an independent depth $H$ uniformly from the integers in $[a\sqrt N,2a\sqrt N]$, $a>0$. For $m$ in this range and $k+m+\ell$ even,
$$q_N(k,m,\ell)=\Pr\{H=m,\ \textstyle\sum_{j\le H}(T_j,Y_j)=(k,\ell)\}
 =\frac{2}{aN^2}\big[g_{m/\sqrt N}(k/N,\ell/\sqrt N)+o(1)\big]$$
uniformly on compact interior sets of the scaled variables. It is zero on the other parity. Given a fixed duration $k/N\to t>0$, divide by $N^{-1}(a^{-1}\int_a^{2a} f_h(t)\,dh+o(1))$, where $f_h=\int g_h(\cdot,y)\,dy$.

**PROVED** transfer rule. Under a reference law on metric spaces let $(C_N,V_N,Y_N)$ converge weakly to $\eta(dc,dv)K_c(dy)$. Let the actual law have density proportional to $W_N\ge0$, with $b_N>0$ deterministic and $\mathbb E|b_NW_N-W(C_N,V_N)|\to0$. Assume $W$ bounded, nonnegative, continuous $\eta$-almost everywhere and $0<\int W\,d\eta$. The new limit is $W(c,v)\eta(dc,dv)K_c(dy)/\int W\,d\eta$. In particular the conditional kernel of the local output in this joint limit survives unchanged. No pathwise continuity of the map producing $Y_N$ is required.

## Why it works

**CHECKED** support differences $(1,1),(1,-1)$ span the even lattice with determinant of absolute value two. Thus the characteristic function $\phi$ has modulus one only at zero and $(\pi,\pi)$ modulo $2\pi$. Near zero choose $n=\lfloor1/(\sqrt{|s|}+|u|)\rfloor$. The scaled arguments $(n^2s,nu)$ stay on a compact annulus. Weak convergence gives locally uniform characteristic-function convergence there, and the limiting density gives modulus strictly below one. Thus $|\phi(s,u)|\le\exp[-c(\sqrt{|s|}+|u|)]$. Fourier inversion at scales $(N,\sqrt N)$ has an integrable majorant for $m\asymp\sqrt N$. The two peaks give $2N^{-3/2}$ on the right parity. Random depth supplies the other $N^{-1/2}/a$. Use the one-dimensional transform $\phi(s,0)$ for the duration, since summing a uniform absolute error over all $\ell$ is invalid.

**PROVED** the paper reserves a noise segment and a guard in each gap. On a stable event the frozen guard and raw pieces force all intervening increments $c_i$ independently of the unknown noise displacements. For retained heights $x_i$ with fixed initial height $x_0$, the needed two-coordinate noises are $d_i=x_i-x_{i-1}-c_i$. A fixed terminal height contributes one further required displacement. With reference mass $r_N(x)>0$ on the needed height vectors and independent raw pieces, use
$$W_N=\mathbf 1_{\rm stable}\prod_j q_N(k_j,d_j)/r_N(x),$$
where $k_j$ are the fixed durations and $q_N(k,(m,\ell))=q_N(k,m,\ell)$. Constants depending only on frozen data cancel. This formula requires the raw weight factorization and all restrictions on the reassembled pieces.

**CHECKED** the first equations have identity diagonal blocks and an integer inverse by successive addition. The terminal equation adds a factor, no new summation variable. For a bounded continuous test, replace $b_N W_N$ in the numerator and denominator by $W$ with errors bounded by the test norm times the stated $L^1$ error and the error itself. Weak convergence and the positive limiting denominator give the rule.

## Limits

**ARGUED** the local limit alone does not give the needed $L^1$ approximation. Check the parity, stability cell, boundary mass, reference denominator and tails separately. An output that records the parity of a constrained displacement can change from a fair bit to a constant. Smoothing on both cosets when only one is available would miss this. I did not verify the paper's global flexible-order stability or conditional bridge assertions.

## Tried on

**ARGUED** for a Wilson slab, reserve an unobserved strip and try to replace its holonomy constraints by a conditional density on the two faces. First measure how the lower density bound or the $L^1$ error scales with the number of independent boundary loops. Even a fixed loss per loop destroys that argument. The paper supplies neither a gauge-compatible independent strip nor a dimension-uniform bound. A closer application would be joint metric and interface scaling limits of other conditioned random maps.

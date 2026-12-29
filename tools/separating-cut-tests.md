---
name: Combining adaptive covariance tests on nested cuts
does: Force a logarithmically divergent band of link fluctuations from persistent site overlap.
use_when: An odd response can be differentiated on every separator but its gradient direction depends on the sample.
kind: bound
field: Edwards–Anderson spin glasses
status: proved
checked: CHECKED by Codex on rotation, variance comparison, shell exponents and normalization
source: https://hexagonmath.org/2612.07440v1 §§1–3, cut and combination lemmas and two counts
found: 2026-12-28
---

## Statement

PROVED. Use the free nearest-neighbor Ising model on $[1,L]^2\cap\mathbb Z^2$ with no field, weight $\exp(\beta\sum J_eX_e)$, $X_{xy}=\sigma_x\sigma_y$, fixed $0<\beta<\infty$, and independent standard normals or independent fair signs for the bonds. Write $V=L^2$, $C$ for the thermal covariance matrix of $X$, $E$ for disorder average,
\[
 P=V^{-2}\sum_{a,b} E|\langle\sigma_a\sigma_b\rangle|,\quad
 H=V^{-1}\sum_{e,f:\ L^\alpha\le d(e,f)\le L^\gamma} C_{ef}^2
\]
with ordered bonds and minimum sup distance of endpoints. For $0<2\alpha<\eta<\gamma<1$, all large $L$,
\[
 P^2\le K L^{-\min(2-2\gamma,\eta-2\alpha)}+
 K(\log L)^{-3/2} E\sqrt H .
\]
$K$ depends only on these exponents, law and temperature. Thus $P\ge q>0$ forces $EH\gtrsim q^4\log^3 L$ eventually.

## Why it works

For $Y=\sigma_a\sigma_b$, $u_e=\operatorname{Cov}(Y,X_e)$, every separating cut $S$ gives $E|\langle Y\rangle|\le A E\|u_S\|_2$. Negating cut bonds reverses the mean. Rotate Gaussian inputs to their negatives through an independent copy and integrate the derivative to get $A=\beta\sqrt{\pi/2}$. For signs the cube noise-semigroup gradient integral gives $\pi/2$ times the norm of half-differences. Single-bond reweighting costs $(e^{4\beta}-1)/4$.

Take unit directions $v_k$ along each restricted $u$ (zero if zero). For deterministic probability weights $w_k$, test $Y$ against $\sum w_k v_k\cdot X_{S_k}$ at fixed bonds. Cauchy gives
$(E|\langle Y\rangle|)^2\le A^2\sum w_k w_l E\|C_{S_k,S_l}\|_{\rm op}$.
Average centers and dyadic shell scales $2^j$ from $L^\eta$ to $L^\gamma/8$, uniformly within each scale. Nearby pairs cost $O(L^{2\alpha-\eta})$ by row sums and admissible shell offsets. For $i\le j$ and distance bin $2^p$, there are $O(V2^{i+p})$ contributing center/radius triples, with squared Frobenius sum $O(2^{2i}VH_p)$ where $H_p$ restricts $H$ to this bin. After division by $V2^{i+j}$ the two geometric factors are $2^{(i-j)/2}2^{(p-j)/2}$. Summation and Cauchy in $p$ leave $\sqrt{\log L}/\log^2 L$.

## Limits

CHECKED these powers and the Gaussian argument. No averaging of matrices before norms. The sign constant grows exponentially with $\beta$. I did not check the sparse-cutoff extensions.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct transfer. A center flip across a separating surface leaves a gauge-invariant local scalar even. Test that parity before attempting a shell average. In four dimensions the two-dimensional counts would also change.
- Two-dimensional spin-glass order (2026-12-28) — ARGUED, open route. Any independent $o(\log^3 L)$ bound on $EH$ in one admissible band rules out persistent mean-square site overlap there.

---
name: Restriction obstructions from an auxiliary base point
does: Lower-bound the cokernel of section multiplication by pairing a restricted cohomology class with a base point.
use_when: Quadratic multiplication factors through a diagonal that becomes an exceptional divisor after a blow-up.
kind: counterexample
field: Algebraic geometry
status: proved
checked: CHECKED the two exact sequence directions, cup-product annihilator and intersection numbers by hand.
source: https://arxiv.org/pdf/2612.39869v1 §2.3 Lemmas 2.6–2.8, §3.1 Lemma 3.1, pp. 5–10
found: 2026-12-26
---

## Statement

PROVED mechanism over $\mathbb C$. Let $X$ be a smooth projective variety, $o\in X$, $E$ an elliptic curve, $Z=\{o\}\times E$ and $N$ a line bundle on $X\times E$. Take a line bundle $J$ on $X$ with $o$ a base point and $H^1(X,J)=0$. Put $B=N^{-1}\otimes p_X^*J$. Then
$$\dim\operatorname{coker}[H^0(N)\to H^0(N|_Z)]\ \ge\
\operatorname{rank}[H^1(B)\to H^1(B|_Z)].$$
To apply it to a map factoring through restriction of a bundle $D$ to a divisor $\Delta$ on a blow-up $\pi:Y\to X\times E$ along $Z$ with exceptional divisor $R$, require $H^1(Y,D)=0$ and $D(-\Delta)\simeq\pi^*N(-R)$. Then the same bound holds for the composite into $H^0(\Delta,D|_\Delta)$.

## Why it works

CITED Künneth and Serre duality. Upstairs the product lands in $H^1(p_X^*J)=H^0(J)\otimes H^1(\mathcal O_E)$, restricting to zero. Downstairs it is a perfect pairing since $K_E$ is trivial. The restriction images annihilate each other. CHECKED. The exceptional exact sequence injects the first cokernel into $H^1(\pi^*N(-R))$ since sections of the pullback and its restriction to $R$ descend. The diagonal exact sequence identifies that group with the second restriction cokernel. Precomposing cannot reduce a cokernel.

In the source $X=J(C)$ for a genus-two curve with Weierstrass origin. The symmetric square is the blow-up at zero. The diagonal class satisfies $7C_o-\Delta=3\pi^*C-R$ with $C_o=\{o+x\}$. The two equal factors descend to this symmetric square times $E$. To force injectivity for $B$, restrict first to an intermediate elliptic divisor times $E$ and then to $Z$, killing the kernel cohomology by fiberwise dual ampleness at each step.

## Limits

CHECKED numerical witness in §2.3. On the fiber use classes $(a,b,c)$ with square $2(ac-7b^2)$. The inverse of $B$ has fiber class $(3,1,2)$, square $-2$, pairing $-9$ with $(28,10,25)$. The threefold cube is $3(890)(-2)+300(-9)(-2)=60$, so $\chi(B)=-10$. With $H^3(B)=0$ this gives at least ten independent obstructions. The two ampleness determinants are $4\cdot2-7=1$ and $3\cdot890-50^2=170$. The geometric input about the particular theta divisor and the full very-ampleness proof have not been rebuilt.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. No direct use. The mechanism detects a missing image by exact duality and imposes no quantitative bound on near-invariance.
- Adjoint syzygy bounds (2026-12-26) — ARGUED. Test strengthened Mukai-type statements by looking for this restriction defect before estimating all Koszul groups. The source examples use an ample divisor with base points.

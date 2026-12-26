---
name: Cubic propagation with coordinate masks
does: Control an oscillatory wave packet transition by a joint ellipse capacity even on arbitrary complex input arrays.
use_when: You must select coordinates between changes of packet scale and keep the exact oscillatory sum at each surviving output.
kind: bound
field: Fourier restriction
status: proved
checked: Codex checked the two papers' hypotheses against each other, the frame normalization, atomic extension and terminal sampling exponent.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026.pdf) §6, uniform propagation of finite packet arrays, and §7, completion [TeX lines 138–348](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/build/sections/05-packets.tex#L138-L348) | [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Diagonal-Fourier-extension-for-positively-curved-surfaces-in-three-dimensions-September-24-2026/Diagonal-Fourier-extension-for-positively-curved-surfaces-in-three-dimensions-September-24-2026.pdf) §3, specialization of the cited packet theorem [TeX lines 222–315](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Diagonal-Fourier-extension-for-positively-curved-surfaces-in-three-dimensions-September-24-2026/build/sections/02-packets.tex#L222-L315)
found: 2026-12-22
---

## Statement

PROVED in 077.12, CITED in 077.13. Work on $\mathbb R^2$ with a fixed smooth spherical graph continued by cutting off its difference from its quadratic Taylor polynomial, with uniformly positive definite bounded Hessian and bounded derivatives of every order at least two. Let $\chi\ge0$ be smooth, supported in a square of side $D$, with $\sum_{\nu\in\mathbb Z^2}\chi(\xi-\nu)^2=1$. Fix $0<\kappa<1/10$, $\epsilon>0$, finite $B\ge1$, bounded frequency region. For dyadic $2\le m\le N\le m^B$, use factors $l=1,m$. Put
$$
 \theta=l/N,\quad r=l^{-2},\quad w=r\theta,\quad
 (\nu,z)\in\theta\mathbb Z^2\times (w/D)\mathbb Z^2 .
$$
Use finite masks in the frequency region and $|z|\le m^B$. For each time bin of length $r$ partitioning $[0,1)$, with left endpoint $t_I$, define
$$
 (P_{l,I}f)_{\nu,z}=\int f(\xi)\chi((\xi-\nu)/\theta)
 e^{2\pi i N^2(z\cdot\xi+t_I\phi(\xi))}d\xi,\qquad
 S_{l,I}=(D\theta)^{-2}P_{l,I}^*.
$$
The per-bin cost of an array $a$ uses $U_\nu=-\nabla\phi(\nu)$, ellipses $E$ of radii $L\ge b\ge\theta$, and independent translations,
$$
 K(a)=\theta^2\sup_{E,u,x}\frac{\sum_{U_\nu\in u+E,\ z\in x+rE}|a_{\nu,z}|^2}{L^{1+\kappa}b^{1-\kappa}},
 \quad G(a)^3=w^2\|a\|_2^2\sqrt{K(a)},\quad
 A(a)=\inf_{|a|\le\sum_j|a_j|}\sum_j G(a_j).
$$
Use finite decompositions with coordinatewise domination. For any finite complex initial array $d$, set $c_I=M_I P_{m,I}S_{1,[0,1)}d$, with $M_I$ any allowed output mask. Then
$$
 r w^2\sum_I\|c_I\|_3^3\le r\sum_I A(c_I)^3
 \le C m^{10\kappa+\epsilon} A(d)^3
 \le C m^{10\kappa+\epsilon}G(d)^3,
$$
using output scales on the left and initial scales on the right. Constants may depend on all fixed choices.

## Why it works

CHECKED. A disk of radius $\theta$ isolates the cost of at least one largest entry. Hence $K(a)\ge\|a\|_\infty^2$ and $G(a)\ge w^{2/3}\|a\|_3$. The triangle inequality passes this lower bound to $A$. Split each input into pieces with its phase, of sizes at most those of the dominating atoms. This transfers the $G$ estimate to $A$ on hereditary supports. Since $N^2w\theta=1$, Parseval on each window gives $S P=1$ for the full frame. At $m=N$, $r w^2=N^{-6}$ and $N^2t_I$ ranges over consecutive integers.

PROVED mechanism. Rebase in each parent time bin of length $r'$. Dividing position and time scales by $r'$ preserves $K$ and multiplies both cubed costs by $(r')^{-2}$. Near equality over many transitions forces persistent growth. [Path counts](killed-paths.md) then supply the time hypothesis of [ellipse propagation](elliptic-propagation.md), where the two complementary mass estimates defeat such growth.

## Limits

Mask whole coordinates only. Removing chosen summands inside matrix products can destroy cancellation. The statement is for a single transition. Composing bounds pays their constants separately. No rate for these constants as the exponents shrink is given. I did not audit the fourth-moment estimates or near-extremizer analysis.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. The frequency shear and critical cubic norm have no established transfer interpretation. The positive power of resolution alone would spoil the proposed pressure bound.
- Higher-dimensional Fourier restriction — ARGUED, untested. Test whether an ellipsoid cost still pays for the number of terminal positions after short axes are raised to their resolution floor.

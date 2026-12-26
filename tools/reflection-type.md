---
name: Reconstruction after eliminating a critical Fourier mode
does: Recover a response from three local data once a covariant derivative lowers the growth allowed by two reflections.
use_when: A reflected fluctuation determinant has one channel at the first forbidden exponential type.
kind: rigidity
field: Quantum field theory
status: conditional
checked: CHECKED the determinant differentiation, transport product rule, Fourier cutoff and sharp obstruction by hand.
source: https://arxiv.org/pdf/2612.39809v1 (9)–(12), supplement S3 and S4.1, especially PDF pp. 9–11
found: 2026-12-26
---

## Statement

PROVED reduction. Let $h,R$ be even holomorphic functions in a connected vertical strip containing $[-1,1]+i\mathbb R$. Suppose $h(1+v)-h(1-v)=R(1+v)-R(1-v)$ wherever both arguments lie there. For $g=h-R$ assume
$$|g(x+iy)|\le C(1+|y|)^p e^{(3\pi-\epsilon)|y|},\quad |x|\le1,\quad\epsilon>0.$$
Then $h=R+a_0+a_1\cos\pi z+a_2\cos2\pi z$, where
$a_1=(g(0)-g(1))/2$, $a_2=-g''(0)/(4\pi^2)-a_1/4$, $a_0=g(0)-a_1-a_2$.

The paper's route to the strict bound uses an insertion between two matrix transports. If $\bar\partial U_o=-U_oD_o$, $\bar\partial U_i=D_iU_i$ and the problematic channel is $B=\bar\partial V+VD_i-D_oV$, then $U_o B U_i=\bar\partial(U_oVU_i)$. This identity requires differentiable factors on the localization patch.

## Why it works

CHECKED. Two reflections continue $g$ with period two. Move the $n$th Fourier contour in the decaying direction. For $|n|\ge3$ the polynomial is beaten by $e^{-\epsilon |y|}$. Solve the three remaining equations. In S3, differentiating $-\tfrac12\mathrm{Tr}(\log(1-CD)+CD)$ twice at fixed $C$ gives $\tfrac12\mathrm{Tr}[(G-C)D_{12}+GD_1GD_2]$ with $G=(1-CD)^{-1}C$. Keep the contact term. S4.1 projects the second insertion onto opposite eigenspaces, constructs $V$ there and integrates the displayed derivative by parts against the finite-part double Cauchy pole. Only the cutoff derivative, outer boundary and coincidence derivative remain. To win, bound all three strictly below the forbidden type.

## Limits

CHECKED sharpness. $(1-\cos(2\pi z))(\cos(\pi z)-1)$ is even, 2-periodic, invisible to all three data and of type exactly $3\pi$. ARGUED application here. The paper gives an argument for the strict gain. I did not verify its regulator limits, projected primitive or reflection input, so no certification of the six physical coefficients.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. Test a winding generating function only after removing explicit nonperiodic terms. A third harmonic or any uncancelled complex zero of the partition function spoils this use for its logarithm. No uniform analytic strip or type gain for Wilson data is established.

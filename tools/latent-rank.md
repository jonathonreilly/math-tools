---
name: Stable nonlinear readout with detectable linear families
does: Construct additive noise that rarely changes an equivariant message yet hits every family of sufficiently high restricted rank.
use_when: An inverse theorem needs rank suppression at constant cost while a nonlinear encoding must survive almost surely.
kind: construction
field: Boolean analysis and hardness of approximation
status: proved
checked: CHECKED by Codex by recomputing the kernel, the uniformity conditioning and the harmonic loss. No replay of the outer reduction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Unique-Games-Theorem-September-23-2026/paper.pdf §3, latent alphabet, especially generic spaces, linear lifts and enlargement. Application in §5, spectral comparison.
found: 2026-12-26
---

## Statement

PROVED · Given \(p>0\) one can fix \(r_*\) **before** \(\ell\). For every \(\ell\ge r_*\) there are finite binary spaces \(K=\mathbb F_2^\ell\subset V\), a map \(C:V\to K\) and rational additive noise \(\mu\) such that
\[
 C(x+k)=C(x)+k,\qquad \Pr[C(x+a)\ne C(x)]\le p,
\quad \inf_{\dim(G|_K)\ge r_*}\Pr[a\notin G^\perp]\ge 1/8.
\]
Here \(x\) is uniform, \(a\sim\mu\) independent and \(G\le V^*\). For rational \(p\) finite search terminates. In a rank-one matrix update \(a l^\top\) with independent uniform binary \(l\), a character with column functionals \(g_i\) has eigenvalue \(\Pr[a\in\langle g_i\rangle^\perp]\). Thus acceptance \(1-\epsilon\) of an equality test on a uniform matrix for a binary vector output puts at most \(8\epsilon\) of the output-character averaged Fourier power at restricted ranks \(\ge r_*\).

## Why it works

PROVED · Put \(B=\mathbb F_q^3,\ q=2^d,\ b=3d\). Set \(Q(x)=(x_2x_3,x_1x_3,x_1x_2)\). A node sums child messages embedded by **all** binary isomorphisms \(J:B\to U_A\), one child per pair \((A,J)\), over field lines \(A\), where
\(U_A=\{(a,Q(a)+w):a\in A,w\perp A\}\)
uses field orthogonality. It reads the sum \((x,y)\) as \(y+Q(x)\). Leaves read a symbol. Add a uniform symbol at a uniform leaf. Allowed translations at a parent are child translations summing to \((0,k)\), inducing shift \(k\). This map is onto since the three coordinate lines already span both components through their update spaces.

CHECKED · Translation leaves the output difference invariant and moves the initial output transitively, so even conditional on the difference the original aggregate is uniform. Given nonzero child difference, \(J\) randomizes it over \(U_A\setminus0\). The polar cross term lies in \(A^\perp\), hence before excluding zero the output change has probability \(1-q^{-2}\). Dividing by \(1-q^{-3}\) gives \(1-\theta\), \(\theta=(q^2+q+1)^{-1}\). At depth \(s\) total change is \((1-q^{-3})(1-\theta)^s\).

PROVED · Trace-pair the dual with \(B\). Any linear lift of the output characters on a space \(S\) to the inputs, agreeing on translations, restricts on each child to \(J^*((g(z),z)|_{U_A})\) with the **same** linear \(g\) for all siblings. Indeed after subtracting the vertical character the remainder vanishes on tuples with zero horizontal sum. CHECKED · A nonzero character dies only on \(A=\mathbb F_q z\) and exactly when \(z\cdot g(z)=\sqrt{z_1z_2z_3}\), by testing \(a=tz\) and moving \(t^2\) through trace.

PROVED · For fixed binary rank \(r\), as \(d\) grows a uniform space has, with probability tending to one, distinct nonzero directions and at most \(3r\) such alignments simultaneously for every \(g\). Write \(z_i(t)=\sum_j x_{ij}t_j\) on binary parameters. Alignment on \(3r+1\) nonzero points puts the radical vector in the span of \(t_jz_i(t)\). Over rational functions the square-root monomials have different exponent parities. Annihilators of the columns would annihilate every \(t_jt_kt_l\), forcing the degree-two span to contain degree three and so, by multiplication, all point indicators. Impossible with \(3r\) columns. Square an augmented minor entrywise and use the CITED polynomial zero bound, then union bound over point sets.

Start at a good rank \(r_0\) inside a full lift. Lose at most one dimension with probability at most \(3r\theta\) on good spaces. On bad spaces use \(2^r\theta\) for any loss. Each fresh \(J\) randomizes the image **after** rank is fixed. Choose \(d\) making bad probability at every positive rank through \(r_0\) at most \(1/(2^{r_0}H_{r_0})\), \(H_r=\sum_{i=1}^r1/i\). CHECKED · The expected harmonic drop per step is at most \(4\theta\). At \(s=\lfloor H_{r_0}/(8\theta)\rfloor\), survival is at least half, and a surviving leaf detects with probability at least half. Choose \(H_{r_0}\ge8(1+\max(0,\log(1/p)))\).

Quotient translations inducing zero. Take one copy for each injection \(B\to K\), sum embedded outputs, quotient again by zero-sum translations and perturb one uniform copy. At rank \(\ge b+2=r_*\), failure of surjectivity onto its dual has probability at most \((2^b-1)2^{-r_*}\) by a union bound. Detection is at least \(3/16\).

## Limits

The alphabet and branching are enormous. The bound concerns joint detection, with no uniform loss for an individual character. The inverse shortcode theorem used later is CITED. The full hardness proof was not verified here.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed as a sufficient test. The example itself hides a stable balanced bit inside the message. Its centered sign has correlation at least \(1-2p\) despite the rank test. A transfer argument needs control of low ranks and nonlinear readouts too. No Wilson realization is asserted.

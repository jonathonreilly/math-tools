---
name: A projected purity test for a transfer with paired modes
does: Use one ordinary trace and two projected traces to bound the full doubling cost at eight times the length.
use_when: A symmetry isolates a block whose complement has spectral multiplicity at least two.
kind: decay-and-gaps
field: Spectral theory and statistical mechanics
status: conditional
checked: Codex · both directions and convolution examples by hand. Finite tail inequality and budget arithmetic in Lean 4.37.1.
source: https://hexagonmath.org/2612.09404v1 §§3–4 for the multiplicity question only. Local derivation with sector-crossing and the cited propagation input in the lane skeleton r1 S12
found: 2026-12-29
---

## Statement

CHECKED · Local adaptation. Fix an integer $t\ge1$, a bounded nonzero positive semidefinite self-adjoint transfer $T$ with $T^t$ trace class and an orthogonal projector $\Pi$ commuting with $T$. Each nonzero eigenvalue of the restriction to $\ker\Pi$ must occur there at least twice. Define
$$Z_j=\operatorname{Tr}T^{jt},\qquad A_j=\operatorname{Tr}(\Pi T^{jt}).$$
The two tests at a **single parameter value** are
$$3A_1\ge 2Z_1,\qquad 3A_2\ge 2A_1^2.$$
For every integer $D\ge8t$ they imply a simple leading eigenvalue and
$$2\log\operatorname{Tr}T^D-\log\operatorname{Tr}T^{2D}\le 2B,\qquad
 B=(27/100)^8+2(127/400)^8,\qquad 30B<1/100.$$

For finite spatial translations $\Lambda$ represented unitarily by $U_x$, assume $T$ commutes with the translations and a unitary spatial inversion taking $U_x$ to $U_{-x}$. Use $\Pi=|\Lambda|^{-1}\sum_{x\in\Lambda}U_{2x}$. This is the projection onto characters equal to their inverses. Inversion pairs all character spaces outside it at each eigenvalue, including multiplicities. Hence $A_j$ is an average of shifted traces. This also works with complex conjugation for a real transfer and real translations.

## Why it works

CHECKED · In the range of $\Pi$, normalize the weights of $T^t$ by $A_1$. Their maximum $a$ dominates their sum of squares, so $a\ge2/3$. The latter sum is at most $a^2+(1-a)^2$, giving $(1-a)/a\le2-\sqrt3<27/100$. Renormalize *all* weights by the visible maximum $aA_1$. The visible tail has sum at most $27/100$. The outside sum is at most $1/(2a)\le127/200$ by the first test. Every outside term is at most half this by multiplicity, so the visible maximum is the actual simple top. The outside eighth powers sum to at most $(127/400)^7(127/200)$. For the visible tail use the eighth power of its sum. Higher real powers only decrease these terms. The doubled trace retains at least the top contribution and $\log(1+B)\le B$.

**CHECKED · What symmetry buys at the same length.** Full short purity $q=Z_2/Z_1^2\ge2/3$ implies both tests. Indeed the top then lies in $\Pi$ and $m=1-A_1/Z_1\le1/3$, so
$ A_2/A_1^2 \ge (2/3-m^2)/(1-m)^2\ge2/3.$
The converse fails. On three sites take cyclic shifts, $\Pi=J/3$ with $J$ all ones, and $T=\Pi+(I-\Pi)/2$ at $t=2$. Then $A_1/Z_1=2/3$, $A_2/A_1^2=1$, yet $q=1/2$. A pair of equal isolated top weights also has $q=1/2$ and no small long-time cost. Full purity alone cannot separate those examples at that reading.

**CHECKED · Cost of the reverse implication under a CITED input.** Assume one rectangular partition function at a fixed coupling with such positive transfer representations along every axis. At fixed transverse sides the transfer stays fixed as its own length changes. Write $F=\log Z$, $F[n]=F(n,n,n,n)$, $\Phi(n)=16F[n]-F[2n]$. Assume the lane's SU(2) propagation implication (skeleton r1, S12) at all needed scales $n\ge3$,
$$\Phi(n)\le1/100\quad\Longrightarrow\quad 0\le\Phi(2n)\le70\Phi(n)^2.$$
If the two tests hold on the four successive axis doublings of a cube of side $D\ge8t$, each with the other three lengths held fixed, then $\Phi(D)\le 2B(8+4+2+1)<1/100$ by telescoping.

Conversely let $\Phi(n)\le1/100$. Set $u=16n$, $D=8u$ and $t=u$. Every directional doubling cost is nonnegative by positivity of the spectral weights. Each of the four short costs $d=-\log(Z_2/Z_1^2)$ with transverse lengths $8u$ or $16u$ occurs in a path of single doublings from the $u$ cube to the $16u$ cube. First grow just those transverse lengths, then double the short axis, then complete the cube. There remain at least three more doublings after the selected step, so its weight in the total is at least eight. Thus
$$8d\le 16^4 F[u]-F[16u]=\sum_{j=0}^3 16^{3-j}\Phi(2^ju)
\le (16^3+16^2+16+1)(7/10)^{16}/70<8/30.$$
Here the recurrence was used four times to reach $u$, then monotonicity in the passing regime. Full purity exceeds $29/30$ by $e^{-d}\ge1-d$. The leading weight is at least this large and must lie in the range of $\Pi$ by simplicity and pairing. Thus $A_1/Z_1>29/30$ and $A_2/A_1^2>(29/30)^2$. Both tests pass. This is an equivalence for existence with a fixed enlargement of the allowed physical size, whenever the larger boxes are admissible. The factor $128$ is sufficient and has not been optimized.

CHECKED · [Lean source](../work/2026-12-27/b11/Crossing.lean) and kernel log verify the finite normalized tail inequality and the two integer comparisons in projectedBudget and reverseBudget. The pairing, power sums, rectangle path, analytic estimates and examples are hand arguments. The propagation theorem is a cited input.

## Limits

CHECKED · A projection containing the simple eigenlines need not leave pairs in its complement. For instance it can cut a doublet in half. Without pairing, weights $(1,1/2)$ with only the first visible pass both tests but the outside eighth power is $1/256>B$. The weaker assumption suffices for [the path test](sector-crossing.md).

CHECKED · A positive model with a massless dispersion shows what fails if only projected purity is tested. On the circle take convolution with the Poisson kernel $(1-r^2)/(1-2r\cos\theta+r^2)$ in normalized Haar measure. The geometric series gives eigenvalues $r^{|k|}$ for $k\in\mathbb Z$. Rotate by $2\pi/L$ for $8\mid L$, $L\ge8$, and use reflection. At $D=L$, $t=L/8$, $r=2^{-8/L}$ write $x=r^t=1/2$. Then $Z_1=(1+x)/(1-x)=3$ and $A_1=(1+x^{L/2})/(1-x^{L/2})\le17/15$. Thus $A_2/A_1^2\ge(15/17)^2>2/3$ while $A_1/Z_1\le17/45$. At $D$ the full cost exceeds $1/100$, since for $y=r^D=1/256$ one minus full purity is at least $4y/(1+y)^3>1/100$. In contrast a fixed physical energy $M>0$ with $r=e^{-M a_{\rm mesh}}$ passes both whenever $M a_{\rm mesh}L\ge 8\log 10$, since then $Z_1\le11/9$ and $A_1,A_2\ge1$. These are one-transfer examples. Neither is a gauge-theory calculation.

**CHECKED · A rejection test on one ordinary torus.** Suppose $t$ is even, translations act by measure-preserving changes of slice variables, and $F=T^{t/2}$ has a real kernel. The two opposite slices have probability density $F(x,y)^2/Z_1$. Choose finite slice labels permuted by translations. Let $B_{ij}$ be the square root of their joint probability, $V_x$ the label permutations and $Q$ the average of $V_{2x}$ over all $x\in\Lambda$. Then
$ A_1/Z_1\le\operatorname{Tr}(Q B^2),\qquad A_2/Z_1^2\le\operatorname{Tr}(Q B^4).$
Indeed $B$ is symmetric. Expand each twisted trace into a cycle of two or four blocks of $F/\sqrt{Z_1}$. Moving the translation through the label projections shifts just the closing index. Bound each product trace by the product of the Hilbert–Schmidt norms, unchanged by the closing isometry. Summing gives the displayed powers. This extends the ordinary block bound in the library's cycle-recovery entry to a translated closing edge. It works even for signed kernels.

For example use the set of maximizing sites of a chosen spatial plaquette trace on each slice. This handles ties equivariantly. When maxima are unique and the joint law is translation invariant, let $p$ be the law of the displacement between them. Then $B_{ij}=\sqrt{p(j-i)/|\Lambda|}$ and $\operatorname{Tr}(QB^2)=\|Q\sqrt p\|_2^2$. A displacement supported on a fraction below $2/3$ of a single doubled-translation orbit violates the first test by Cauchy–Schwarz. If the label also includes a translation-invariant amplitude bin, the same matrix bounds hold.

**CHECKED · Independent finite test.** [Integer matrix script](../work/2026-12-27/b11/check_matrices.py) and log. At $N=8$ use three sites and two internal labels. Set $X$ to have diagonal $N+x$ and off-diagonal $N-x$, $Y=\operatorname{diag}(y,z)$ for integers $0\le x\le N$, $0\le y,z\le N+x$. Use $X+2Y$ as diagonal site blocks and $X-Y$ elsewhere. The Fourier blocks are $3X,3Y,3Y$, all positive semidefinite. Direct multiplication at $t=2$, $D=16$ gave 322 passes among 1,581 matrices, including 226 with full short purity below $2/3$. Every pass met the trace-ratio budget. Forgetting the internal label rejected 507 matrices, all failures. It missed 752 failures. These counts describe that grid only.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) Open, first choice. At $D=8t$ and a common Wilson coupling, try the ratio of the average doubled-shift trace to the ordinary trace on the short torus first. On any of the four shapes, $\operatorname{Tr}(QB^2)<2/3$ or $\operatorname{Tr}(QB^4)<8/27$ kills the test at that size from the ordinary two-slice table alone. The latter threshold follows by multiplying the two required bounds. A coarse pass is inconclusive. If this passes, compare the two averaged traces by the second test. The two estimates in the Wilson theory, with constants uniform in the mesh, remain missing. The spectral algebra also applies to U(1). Its dynamics would have to fail a premise on the relevant family.

---
name: Equalizing Euler contributions on blowup layers
does: Bounds the zeroth homology length of a short free complex from the depth of its entries and its ranks.
use_when: Different homological degrees contribute alternating sums over nested intervals of twists.
kind: bound
field: Commutative algebra and algebraic geometry
status: proved
checked: Codex · Checked the two degree cutoffs by hand and the exact variant's integer telescoping and root inequalities in Lean 4.37.1.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Lechs-multiplicity-conjecture-September-23-2026/paper.pdf §2, complex estimate, Euler comparison, root bundle and final sign argument
found: 2026-12-27
---

## Statement

PROVED · Let $C$ be commutative, $h\ge1$, $I=(z_1,\ldots,z_h)$. On modules killed by some power of $I$ let $\lambda\in[0,\infty]$ be additive on short exact sequences, zero on zero. Require sums and filtered colimits of zero-length modules killed by a common power to have length zero. For every integer $a\ge1$ require
\[
 0<\mu=\lambda(C/I)<\infty,\qquad
 \lambda(C/(z_1^a,\ldots,z_h^a))=a^h\mu,\qquad
 \lambda H_{>0}(z_1^a,\ldots,z_h^a;C)=0
\]
(the last condition is degreewise Koszul homology). Let $F$ be a finite free complex in degrees $0,\ldots,h$ locally contractible outside $V(I)$, with ranks $b_i$, $\sum(-1)^ib_i=0$, all differentials in $I^s$, $s\ge1$ integral. Its homology is killed by a power of $I$, has finite length, and has length zero in positive degrees. The paper obtains
\[
 \lambda H_0(F)\ge\mu s^h(b_0-A_h\textstyle\sum_i b_i/s)
\]
for a constant depending only on $h$.

**ARGUED · Sharpening from the same intermediate lemmas.** Under exactly these hypotheses the right side can be replaced by $\mu s^h b_0$. The finite difference below is my derivation. The paper uses a derivative and rounding.

## Why it works

On the blowup let $L=I\mathcal O$. Replace $F_i$ by $G_i=L^{-is}F_i$. The entries have the required divisibility. The quotient by the pullback in degree $i$ has layers $l=-is,\ldots,-1$. The paper compares *eventual images* between thickenings to recover the original homology. A single thickening has Euler value zero. Its graded comparison identifies exceptional cohomology with projective-space cohomology up to length zero.

For decreasing integral roots $r_1,\ldots,r_{h-1}$ take the pushforward of $\boxtimes_j\mathcal O(-1-r_j)$ under multiplication of binary linear forms $(\mathbb P^1)^{h-1}\to\mathbb P^{h-1}$ (CITED construction of Eisenbud–Schreyer, base change proved here). The rank is $(h-1)!$. Twist $u$ has Euler polynomial $P(u)=\prod_j(u-r_j)$ and cohomology only in degree $\#\{j:r_j>u\}$, or none at a root.

CHECKED by hand · It suffices that $-(j+1)s\le r_j<-js$. In a layer of $G$ with $u=l-is$, for $l\ge0$ no $j\ge i$ contributes, so total homological degree is $\ge0$. For $l<0$ all $j<i$ contribute, so total degree is $\le1$. Large positive twist maps into the complex vanish on hyperhomology, and so do maps out to large negative twists (§2). Thus the former layers exclude negative homology by injection and the latter exclude positive homology by the connecting surjection from degree one higher, all modulo length zero. This also checks the newly allowed left endpoint. The paper's Euler comparison now gives
\[
 0\le (h-1)!\lambda H_0(F)+
 \mu\sum_{i=1}^h(-1)^ib_i\sum_{l=-is}^{-1}P(l).
\]

ARGUED · Put $H(x)=\prod_{a=1}^h(x+as)$. Use the preceding inequality **once per omitted factor** $m=1,\ldots,h$, with
\[
 P_m(x)=\prod_{a<m}(x+as+1)\prod_{a>m}(x+as).
\]
The roots in order are $-js-1$ for $j<m$, $-(j+1)s$ otherwise. They satisfy the slots even at $s=1$. Shift factors from left to right. Each change contributes $P_m$, so $\sum_m P_m(x)=H(x+1)-H(x)$. Every nonempty layer sum after adding the inequalities is $H(0)-H(-is)=h!s^h$. The rank term is $h!\lambda H_0(F)$ and $\sum_{i>0}(-1)^ib_i=-b_0$. This proves the stated sharpening given the geometric comparison. For $h=2$ the two tests are $x+2s$ and $x+s+1$.

## Limits

CHECKED · [Lean source](../work/ExactLayers.lean) and [log](../work/ExactLayers.log) check the omission identity, the explicit double sum of root products, order and band inequalities over integers. The interpretation as bundles, length theory, Euler comparison and final inequality are hand arguments. I have not independently rebuilt the geometric inputs or perfectoid constructions. Summing over all $m$ is essential. There is no assertion that each individual polynomial gives the exact coefficient.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, failed for volume asymptotics alone. Look for a positive inequality for each placement of a seam whose sum is a discrete difference. A homogeneous free energy plus a constant has unchanged bulk and arbitrary defect. Exact cancellation helps only with separate, correctly signed inequalities controlling the remainder. See the [transfer test](../work/wilson-swap.md).
- Multiplicity bounds for short complexes — ARGUED, test on a powers-of-parameters Koszul complex. Its zeroth length is $s^h\mu$ and $b_0=1$, so the improved coefficient is sharp.

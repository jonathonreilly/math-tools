---
name: Compare thermal purity by mixed resolvent traces
does: Bound a doubled-period trace ratio by normalized products of two resolvent differences with any upper spectral scale.
use_when: A common trace comparison is available at simple shifts but precise vacuum normalization is out of reach.
kind: decay-and-gaps
field: Spectral theory and statistical mechanics
status: conditional
checked: CHECKED by Codex by pairwise summation and a multiplicity counterexample. Lean checks the polynomial and finite sum inequalities. Wilson hypotheses remain open.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Deterministic-nonbipartite-Ramanujan-graphs-in-every-fixed-degree-September-23-2026/paper.pdf §8, projector estimate for the difference idea. Thermal comparisons derived here.
found: 2026-12-26
---

## Statement

**CHECKED — conditional extension.** Let \(T\ne0\) be compact, self-adjoint and positive semidefinite, \(T^k\) trace class for an integer \(k\ge1\). Take a real \(s\ge\|T\|\), for example \((\operatorname{Tr}T^k)^{1/k}\). Write \(R=T/s,\ A_j=I+j(I-R)\). For positive integers \(m>n\), \(D=k+m+n\), define
\[
 F=R^k A_m^{-1}A_n^{-1}
   =R^k\frac{m A_m^{-1}-n A_n^{-1}}{m-n}.
\]
Take \(G\) by another such pair \(u>v>0\) with \(u+v=m+n\), allowing \(G=F\). Then
\[
 \frac{\operatorname{Tr}R^{2k}}{(\operatorname{Tr}R^k)^2}
 \le C:=\frac{\operatorname{Tr}(FG)}
              {\operatorname{Tr}F\,\operatorname{Tr}G}
 \le \frac{\operatorname{Tr}T^{2D}}{(\operatorname{Tr}T^D)^2}.
\]
This comparison needs no lower trial scale, vacuum vector or gap assumption. Distinct shifts let one use only simple resolvents.

## Why it works

The difference identity follows by clearing the denominators. On \(0\le r\le1\), \(r^j(1+j(1-r))\) is increasing, with derivative \(j(j+1)r^{j-1}(1-r)\). Thus, among the eigenvalue weights
\[
 b=r^k,\quad f=r^k/[(1+m(1-r))(1+n(1-r))],\quad p=r^D,
\]
all are increasing and both \(f/b,\ p/f\) are increasing on positive modes. The same holds with \(g\) for the second pair. For increasing test values \(h_i\), total \(F_1=\sum_i f_i\), \(P_1=\sum_i p_i\),
\[
 F_1\sum_i p_i h_i-P_1\sum_i f_i h_i
 =\tfrac12\sum_{i,j}(p_i f_j-p_j f_i)(h_i-h_j)\ge0 .
\]
Use \(h=g\) to replace normalized \(f\) by normalized \(p\) in the inner product, then \(h=p\) to replace \(g\). The lower inequality follows by replacing normalized \(b\) twice. All sums converge since the weights are bounded by \(b\). Zero modes contribute zero. With four distinct shifts \(J=\{m,n,u,v\}\), partial fractions give
\[
 \operatorname{Tr}(FG)=\sum_{j\in J}
 \frac{j^3}{\prod_{i\in J\setminus\{j\}}(j-i)}
 \operatorname{Tr}(R^{2k}A_j^{-1}).
\]
Multiply by the four denominators and evaluate at their four distinct zeros. The signed coefficients make a common reference important when subtracting large backgrounds.

**CHECKED — alternative with a lower scale.** If \(0<L\le\|T\|\) and \(\|T\|/L<1+1/m\), form just \(F\) with \(s=L\). Then \(U=\operatorname{Tr}F-1\) dominates \(\sum_{i\ge1}(\lambda_i/\lambda_0)^D\), numbering eigenvalues from the largest with multiplicity. Indeed \(r^j(1+j(1-r))\le1\) even for \(r>1\), since the decrement from \(j\) to \(j+1\) is \((j+1)r^j(1-r)^2\). Both denominators are positive, so each summand dominates \(r^D\). The top summand covers the subtraction. Keeping the top term in the doubled trace bounds the log defect by \(2\log(1+U)\le2U\). This option needs only the two shifts at time \(k\).

**CHECKED — verification.** [Balance.lean](../work/openai/b30/Balance.lean) checks the monotone polynomial product and the pairwise summation argument for finite integer tables, including the squared purity comparison. [Edge.lean](../work/openai/b30/Edge.lean) checks the cleared inequality for the lower-scale variant. See Balance output and Edge output. Rational cases follow by scaling. Spectral calculus, the infinite sums, partial fractions and logarithms are hand arguments. The single-factor inequality also occurs in LIBRARY's resolvent-order.md. Here the object compared is the normalized full trace on a box.

## Limits

For \(T=\operatorname{diag}(1,1/2,\ldots,1/2)\) with \(2^{2k}\) copies of \(1/2\), take \(s=1,\ n=k,\ m=2k,\ D=4k,\ G=F\). The true excited sum is \(2^{-2k}\), but \(U=2^k/((1+k)(1+k/2))\) diverges and \(C\le1/(1+U)\) tends to zero. A loose upper scale can also give little improvement over time \(k\). For the lower scale reject a trial immediately if \((\|T\|/L)^D>1+1/3000\) at the proposed tolerance. Using a lower scale in the monotonicity proof is invalid above \(r=1\).

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), open.** On each of the four same-coupling rectangles of [the slab test](gated-slab.md), try \(k\) near \(D/2\), \(m,n\) near \(D/3,D/6\), \(u,v\) near \(3D/8,D/8\), preserving the sums. \(C\ge1500/1501\) gives a log loss at most \(1/1500\). Alternatively use \(U\le1/3000\). Both suffice by summing with weights \(8,4,2,1\). First check multiplicities at the smoothing time \(k\) and the error of the four-shift subtraction. For a direct rejection, \(\|F\|/\operatorname{Tr}F<1500/1501\) forces \(C\) below target. No uniform Wilson estimate or group distinction is supplied here.

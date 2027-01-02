---
name: Connected sets of high conditional Wilson action
does: Bound large connected sets of links far above their individual conditional minima, uniformly in the coupling and box.
use_when: The required defect is measured relative to the best single-link replacement with all neighbors fixed.
kind: concentration
field: Lattice gauge theory
status: conditional
checked: Assistant derived the measure estimates by hand. Lean 4.37.1 checked the four-color identities and two integer inequalities.
source: https://arxiv.org/pdf/2612.36958 §4.2 pp. 9–10 (disjoint selections only), independent Wilson application here
found: 2026-12-29
---

## Statement

CHECKED, independent application. Use the four-dimensional periodic lattice of integer side lengths \(D_j\ge3\), \(V=\prod_jD_j\), with \(4V\) positively oriented links, independent Haar reference measures on SU(2), and density proportional to
\[
 \exp\left(\frac\beta2\sum_p\Re\operatorname{tr} U_p\right),\qquad \beta\ge0 ,
\]
counting each geometric plaquette once. Join links sharing a plaquette. In unit quaternion coordinates let \(s_\ell\) be the sum of the six three-link detours oriented from the start to the end of \(\ell\). Let
\[
 X_\ell=\beta(|s_\ell|-U_\ell\cdot s_\ell)\ge0 .
\]
This is the reduction in action achieved by optimizing that link alone. Put \(c=4\) for all even sides. In general use
\[
 p_i=\prod_{j:\,D_j\ {\rm odd}}\left(1-\frac{1+\mathbf 1_{j=i}}{D_j}\right),
 \qquad c=4/\min_i p_i .
\]
For every deterministic set \(A\) of links and \(a>3/2\), even conditional on all links outside \(A\),
\[
 \Pr\left\{\sum_{\ell\in A}X_\ell\ge a|A|\ \bigg|\ U_{A^c}\right\}
 \le e^{-|A|I(a)/c},\qquad I(a)=a-\tfrac32-\tfrac32\log(2a/3).
\]
Call a connected \(k\)-link set bad if it passes this high-cost threshold. Write \(B_k=4V\,18^{2(k-1)}e^{-kI(a)/c}\). The probability that no set of at most \(k(h-1)\) links intersects every bad \(k\)-set is at most \(B_k^h/h!\) for integers \(h,k\ge1\).

In particular for sides at least 25, \(a=44\), the probability that a fixed link belongs to some bad set of size at least \(m\ge1\) is at most
\[
 \frac{3}{2048}\,3^{-(m-1)}.
\]

## Why it works

CHECKED. With the other links fixed, the six action terms give a density proportional to \(\exp(\beta U_\ell\cdot s_\ell)\). For \(\alpha=\beta|s_\ell|>0\) the aligned coordinate \(x\) of Haar measure on \(S^3\) has density proportional to \(\sqrt{1-x^2}\). Thus \(y=\alpha(1-x)\) has tilted density proportional to
\[
 e^{-y}\sqrt y\,\sqrt{(2-y/\alpha)_+},\quad y\ge0 .
\]
This is a Gamma law of shape \(3/2\), rate 1, reweighted by a decreasing function. Its moment generating function is at most \((1-t)^{-3/2}\) for \(0\le t<1\), by the nonpositive covariance of opposite monotone functions (subtract two independent copies). When \(\alpha=0\), \(X_\ell=0\). Any class with no shared plaquette is independent conditional on its complement, with this same bound on each factor.

CHECKED. Label the four directions by the vectors \(d_i\in\mathbb F_2^2\). At site \(x\) take \(s=\sum x_i d_i,\ p=\sum x_i\bmod 2\). Color an \(i\)-link by \(s+(M+pI)d_i\), where \(M(a,b)=(b,a+b)\). The color agrees at the other endpoint. In a square with directions \(i,j\), the opposite colors differ by \(v=d_i+d_j\). The two incident ones differ by \((M+pI)v\), neither zero nor \(v\). Thus all four are distinct. This is periodic on even tori.

For each odd side independently remove a uniformly chosen vertex layer normal to it. Retain only links with both endpoints surviving and use coordinates cut at the missing layers. Two retained links sharing a plaquette still get distinct colors. Choose one color uniformly. A direction-\(i\) link enters with probability \(p_i/4\). Thin further to the common probability \(1/c\), independently of the gauge field. Intersect this random set with \(A\), giving \(R\).

CHECKED. Let \(E\) denote expectation conditional on \(U_{A^c}\), and \(\pi_R\) the deterministic selection probabilities. Apply weighted Hölder **before** averaging the moment bounds. For \(0\le t<1/c\),
\[
 E e^{t\sum_A X}
 \le\prod_R (E e^{ct\sum_R X})^{\pi_R}
 \le (1-ct)^{-3|A|/(2c)} .
\]
The first step uses the inclusion probabilities pointwise. The second conditions further on all links outside \(R\). Set \(ct=1-3/(2a)\) in the exponential Markov bound. Simultaneous badness of disjoint sets implies the same threshold on their union, which supplies the product bound in [disjoint deletion](disjoint-deletion.md) without conditional independence between those sets.

CHECKED. There are at most \(18^{2(k-1)}\) connected \(k\)-sets through a root. Trace a spanning tree twice in the graph of degree at most \(6\cdot3\), recovering the visited set. For sides at least 25, \(p_i\ge(23/25)(24/25)^3\ge4/5\), so \(c\le5\). Since \(\log(88/3)<4\) and \(\log2<0.7\), \(I(44)/5>10\log2\). Sum the rooted bounds starting at \(m\), with \(18^2/1024\le1/3\). [Lean](../work/2026-12-23/b15/Coloring.lean) verifies the local color table, endpoint invariance and integer comparisons. Kernel log.

## Limits

CHECKED. The threshold is dimensionless and the bound is uniform. It does not compare two volumes. The union over roots costs \(4V\). A vanishing staple contributes zero even if its neighboring plaquettes are rough. The library's staple-cube-tail.md targets that different event. This proof estimates the original field. Reoptimizing several links changes the neighbors' costs.

## Tried on

- Yang–Mills (2026-12-29) — CHECKED for the stated local tail only. ARGUED, open as a way to remove long sets of large local costs from a comparison of two volumes. The immediate obstruction is a flat commuting connection with arbitrary commuting torus holonomies. Every \(X_\ell\) vanishes there. A successful next step must estimate transport through the low-cost region and demonstrate cancellation of the cost of the local exceptions between volumes. No gap or small pressure follows here.

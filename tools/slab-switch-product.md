---
name: Product of missed exchanges on periodic slabs
does: Bound a doubled-period trace defect by local bridge comparisons along two ordinary independent loops.
use_when: A proof can pay a moderate midpoint cost on many disjoint slabs but cannot afford a uniform comparison across a whole slice.
kind: decay-and-gaps
field: Positive transfer kernels
status: conditional
checked: Codex derived the trace identity and a counterexample by hand and verified the finite integer matrix inequality in Lean
source: New application here inspired by https://hexagonmath.org/2612.08036v1 §5 Ratio mixing and https://hexagonmath.org/2612.08032v1 §§4–5 One-point functions and density moments
found: 2026-12-26
---

## Statement

**CHECKED** Conditional criterion derived here. Neither paper states it. Let \(K_1,\ldots,K_m\), \(m\ge2\), be strictly positive bounded measurable integral kernels on one probability space. Use composition with respect to that measure and cyclic integrals for traces. Write
\[
 M=K_1\cdots K_m,\quad Z=\mathrm{Tr}\,M,\quad Z_*=\mathrm{Tr}\,M^2.
\]
Sample two independent loops with density \(Z^{-1}\prod_i K_i(x_i,x_{i+1})\) each, identifying the last output with the first input. Write \(X_i=(x_i,x'_i)\) for the paired sites and \(P\) for coordinate exchange. For a step \(X=(x,x')\) to \(Y=(y,y')\) put
\[
 A_i(X,Y)=K_i(x,y)K_i(x',y'),\qquad B_i(X,Y)=A_i(X,PY).
\]
Pick measurable \(0\le C_i\le A_i\) with \(C_i(X,PY)=C_i(X,Y)\). Then
\[
 1-\frac{Z_*}{Z^2}\ \le\
 E\prod_{i=1}^m\left(1-\frac{C_i(X_i,X_{i+1})}{A_i(X_i,X_{i+1})}\right).
 \tag{1}
\]
The largest such \(C_i\) is \(\min(A_i,B_i)\). In particular the best direct factors are \((1-B_i/A_i)_+\). No independence across slabs is assumed. For a positive symmetric transfer with \(K_i=T^{l_i}\), \(Z_*=\mathrm{Tr}\,T^{2\sum l_i}\). Then the left side is nonnegative.

**CHECKED** Bridge option. If \(K_i=L_i R_i\) with bounded strictly positive kernels, define on the middle slice \(f(z)=L_i(x,z)R_i(z,y)\), \(g(z)=L_i(x',z)R_i(z,y')\). One admissible shared weight is
\[
 C_i=(\int\sqrt{fg})^2,\qquad C_i/A_i=\operatorname{Aff}(f/\int f,g/\int g)^2
\]
where affinity integrates the geometric mean. If the factors are also bounded below by positive constants for this fixed system, put \(F(t)=\log\int f^{1-t}g^t\), and \(E_t\) expectation under its normalized integrand. With \(H=\log(g/f)\),
\[
 J_i=-\log(C_i/A_i)=\int_0^{1/2}(E_{s+1/2}H-E_sH)\,ds .
 \tag{2}
\]
A bound on this increment may be cheaper than estimating the four boundary kernels. All constants added to \(H\) cancel.

## Why it works

**CHECKED** Treat \(P\) also as the exchange operator. Each \(A_i\) commutes with \(P\), so it preserves functions odd under exchange. Each \(C_i\) annihilates them by the invariant product measure. Thus for \(D_i=A_i-C_i\)
\[
 A_1\cdots A_m(I-P)=D_1\cdots D_m(I-P).
\]
Tracing the left gives \(Z^2-Z_*\), since the exchange joins the two loops end to end. On the right drop \(\mathrm{Tr}(D_1\cdots D_m P)\ge0\) by entrywise nonnegativity. Divide by \(Z^2\). This argument uses only absolutely integrable products. For general measurable kernels one can also telescope the difference inside the cyclic integrals and exchange all later paired variables at the position of a shared factor. The bound keeps the ordinary loop law throughout.

For the bridge weight, exchanging either end preserves \(fg\). Cauchy–Schwarz gives both dominations. Integration of \(F'(t)=E_t H\) gives (2) since \(J_i=F(0)+F(1)-2F(1/2)\). One may alternatively split \(H\) into local terms and take differences of their expectations before bounding.

**CHECKED** The [Lean calculation](../work/2026-12-26/b13/SwapBound.lean) proves the pointwise odd-action identity and upper inequality for repeated finite integer matrices, with a general common part and also the minimum. Apply it to a point indicator at each input and sum. Clearing denominators handles rational entries. The cyclic trace interpretation, unequal factors, continuous integrals and interpolation are hand arguments. Final kernel log.

## Limits

**CHECKED** Even the largest common part can lose almost everything. Take \(m=12\), and a state with \(n\) independent fair signs, with product kernel of \(1+rxy\) in each coordinate, \(r=n^{-1/4},\ n\ge2\). The one-coordinate eigenvalues are \(1,r\). Thus
\[
 Z_*/Z^2=\left(\frac{1+r^{24}}{(1+r^{12})^2}\right)^n\longrightarrow1.
\]
But for each step \(E\min(1,B_i/A_i)\le E\sqrt{B_i/A_i}\). Its one-coordinate expectation is at most
\[
 (1-r^2/2)(1+r^{11})^2/(1+r^{12})^2 .
\]
Indeed a single loop edge has density \((1+rxy)(1+r^{11}xy)/(1+r^{12})\). Bound the return factors by \(1+r^{11}\) and integrate the geometric mean of the two pairings. Equal starting signs give one and unequal signs give \(1-r^2\), each with probability one half under the base law. The \(n\)-th power of the bound tends to zero. By \(1-\prod(1-c_i)\le\sum c_i\), the right side of (1) tends to **one**. This example rules out inferring local success from global purity. It is a test of the comparison, not a Wilson counterexample.

**CHECKED** Blocking can help. If two successive factors are replaced by their composition, the new minimum residual is at most the product of the two old minimum residual kernels, entry by entry. Apply the odd identity to the two steps. The new residual is the positive part of the difference between the old residual product and its exchanged version. At two equal symmetric slabs the discarded crossed trace vanishes because the two residual orientations have disjoint support. In that case the minimum version is an identity, hence by itself gives no new estimate.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). On each of four rectangular doublings, at least 12 slabs with \(J_i\le\log 2\) except on an event of probability at most \(2^{-12}\) suffice. Then (1) is at most \(2^{-11}\). Alternatively, for equal slabs the single-edge moment \(E[(1-B_i/A_i)_+^m]\le1/1501\) suffices by Hölder. Test the latter on coarse slabs first. Failure invalidates that moment criterion, leaving (1) available. A uniform bound specific to the Wilson law is open. See the [application](../coverage/2026-12-26.md).
- **ARGUED** For reversible finite chains, one can test these moments under ordinary Markov bridges without simulating a twisted ensemble. The example above cautions against splitting across too many weakly informative coordinates.

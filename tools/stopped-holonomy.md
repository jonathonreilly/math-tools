---
name: Averaging stopped loops before recovering curvature
does: Controls a quadratic holonomy coefficient outside a small exceptional set using only a chartwise square-integrable connection and smooth interior loop jets.
use_when: Individual curves may be exceptional for a weak connection and the frame bound seems to require the transport estimate being sought.
kind: rigidity
field: Low-regularity Lorentzian geometry
status: proved
checked: CHECKED by Codex for the stopping bootstrap and common exceptional set. Lean checked eighteen interpolation moments and the exponent margins. Construction of smooth observation boxes and weak exits not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generic-Future-Inextendibility-with-Square-Integrable-Connection-Near-a-Fixed-Kerr-Spacetime-September-23-2026/paper.pdf §§6–7, loop jets and averaged holonomy | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generic-C1-Future-Inextendibility-Near-Rotating-Subextremal-Kerr-Spacetimes-September-23-2026/paper.pdf §8, loop estimates and eighteen-node formula
found: 2026-12-28
---

## Statement

PROVED in the stated scaling regime. Here are the sufficient estimates used in the argument. Let \(r=e^{-\kappa T},\ h=r^{1/16},\ \kappa>0,\ Q=e^{o(T)}\ge1\). With a common parameter measure \(\nu\), consider a fixed finite number of smooth interior loop families with four edges, length parameter \(0\le l\le17h\), based holonomy matrix \(H(l)\), \(H(0)=I,\ \|\partial_l^{18}H\|\le Q\). At each good parameter select a chart from a uniformly finite list with base distance to its boundary at least \(m>0\), and initial change of frame \(M_0\) and inverse bounded by \(C\). Suppose the following hold with fixed constants for every sampled \(l=jh,\ 1\le j\le17\).

- In each selected chart \(\int|\Gamma|^2dy\le C\). At every fixed edge time the pushforward of the before-stop parameter measure in that chart is bounded by \(C r^{-1}dy\). The pulled-back connection agrees with the interior one for almost every such parameter and edge time.
- Use edge times in \([0,1]\), one continuous frame and one stop for the whole concatenation at \(\|M\|=K>2C+1\) or displacement \(m/2\). Before it, \(y'=Mf,\ M'=M\mathsf A-\Gamma(Mf)M,\ |f|\le C lr,\ |\mathsf A|\le lQ\). The frame returns to its initial value on closing the loop. The chart velocity contracts the connection in ordinary parallel transport.

Outside one set of measure \(O(r^{1/16})\) in the good family,
\[
 \|H''(0)/2\|\le C'(r^{13/32}+Qr)=o(r^{1/4}).
\]
In the weak-exit application \(F_1=r^{-1}\partial_v\) and the rectangle sides are \(l\partial_v,lrX\). The coefficient represents \(\pm R(\partial_v,rX)\). Evaluating on \(F_1,X\) cancels the scale \(r\), giving the unscaled curvature component when the frame metric is bounded.

## Why it works

In the source the edge positions at fixed time are translates independent of bounded momentum labels. Enlarge the stopped integral over all these labels. Isometry and the volume density give the Jacobian bound without an along-edge frame estimate. Fubini justifies representatives for almost all parameters. The stopped integral \(I_e=\int_{\rm before\ stop}|\Gamma|ds\) has second moment at most \(C/r\). Discard \(I_e>r^{-1/2-1/32}\) for the finitely many edges, sizes and directions. The union costs \(O(r^{1/16})\). The frame change before the stop is \(O_K(lQ+lr^{1/2-1/32})=o(1)\), displacement \(O_K(lr)\). Thus no stop occurs. Chart transport followed by conjugation at the base gives \(\|H(jh)-I\|\lesssim jh r^{1/2-1/32}\).

CHECKED. For \(F=H-I\), let \(c_j\) be the coefficient of \(x^2\) in the Lagrange polynomial for node \(j\) on \(0,\ldots,17\). Then
\[
 \left\|F''(0)/2-h^{-2}\sum c_jF(jh)\right\|
 \le Q h^{16}\sum |c_j|j^{18}/18!.
\]
The sampled term costs \(r^{1/2-1/32}/h=r^{13/32}\). In the \(C^1\) paper, the stronger pointwise bound \(jh\, r\, e^{o(T)}\) instead yields \(r^{15/16}e^{o(T)}+Q r=o(r^{7/8})\). [LoopJets.lean](../work/LoopJets.lean) gives the integer weights with common denominator 605404800 and checks \(\sum c_j j^k=1_{\{k=2\}}\) for every \(0\le k<18\), plus the exponent margins in units of \(1/32\). Taylor's remainder and the geometric estimates are hand arguments.

## Limits

An \(L^2\) connection alone gives no restriction to one prescribed loop. The high derivative bound is on the smooth interior family. The argument makes no simultaneous estimate on all sizes. Large interpolation constants are harmless only with strict asymptotic margins.

## Tried on

- SU(2) Yang–Mills (2026-12-28) — ARGUED. Average shifted loops on positive-flow-time fields and check the eighteenth size derivative in physical units first. Raw lattice loops have discrete sizes. Smoothing may ruin an exact transfer identity and Abelian fields satisfy the same interpolation. Failed as a direct pressure test.
- Strong cosmic censorship at weak regularity — ARGUED. For other matter models test the pre-stop density and uniform jet budgets before constructing a packet.

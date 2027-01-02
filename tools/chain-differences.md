---
name: Mixed differences of normalized chain weights
does: Gain the product of all weak chain amplitudes in a connected response even with hard constraints.
use_when: Deleting a link anywhere on a chain makes the rest of that chain invisible to a normalized expectation.
kind: multiscale
field: Random constraint systems
status: proved
checked: CHECKED by Codex by subset cancellation and a geometric-series coefficient bound
source: https://hexagonmath.org/2612.07447v1 §§5–7, Möbius formula, piece expansion and analytic bound
found: 2026-12-28
---

## Statement

PROVED in the paper's model. CHECKED abstract form. Partition a finite index set into $h$ singletons and $k$ nonempty chains. Suppose a bounded statistic $m(C)$ for retained indices $C$ depends only on which pieces are fully present. With singleton choices fixed at $\omega$, suppose
\[
 m=\frac{\int F W_\omega\prod_{p\ {\rm present}}(1+x_p U_p)\,d\mu}
 {\int W_\omega\prod_{p\ {\rm present}}(1+x_p U_p)\,d\mu}
\]
on a common probability space, $|F|,|U_p|\le1$ real, $|x_p|<1$ real, $W_\omega\ge0$ integrable of positive integral for each $\omega$. Put $r=0.4/(k+1)$, $L=\{p:|x_p|\le r/2\}$. For the full set $B$,
\[
 \left|\sum_{C\subseteq B}(-1)^{|B\setminus C|}m(C)\right|
 \le 3\cdot2^{h+k-|L|}\prod_{p\in L}\frac{2|x_p|}{r}.
\]
A zero amplitude annihilates the difference. In particular $|x_p|\le\lambda^{\ell_p}$, $0<\lambda<1$, buys decay in the sum of lengths, with prefactor at most $3\cdot2^{h+k}(2/r)^k$.

## Why it works

All proper subsets of one chain have signed multiplicity $-1$ in total. Thus inclusion–exclusion acts once per chain. Freeze the stronger factors inside $W$. Replace the weak $x_p$ by $z_px_p$ with $|z_p|\le r/|x_p|$. The product differs from 1 by at most $e^{0.4}-1<1/2$. The ratio has modulus at most 3 independently of the total mass of the base weight. The paper integrates mixed derivatives. Independently, in the Taylor series only monomials containing every weak variable survive the difference. Cauchy and geometric summation give $\prod |x_p|/(r-|x_p|)$ times 3. Sum over frozen choices.

In §5 the alternating posterior increments sum back to a conditional mean. Projecting the residual onto the desired sign character cancels it by Bayes' rule. A missing clause leaves peelable ends, and averaging each private variable reduces an intact path to a binary transmission factor.

## Limits

The projection identity alone gives no decay. The prefactor grows like a factorial in the number of chains. I did not check the full block enumeration or hardness theorem. A signed base measure invalidates the denominator bound.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED by hand, a conditional deletion shortcut fails. For Haar $U$ and $\chi=\operatorname{Tr}/2$ on $SU(2)$, let $x=\chi(AU)$ and $y=\chi(U^{-1}B)$. Substitution $U=BV$ and symmetry of the imaginary quaternion coordinates give $E[x\mid y]=\chi(AB)y$. A transverse weight $e^{\beta y}$ therefore produces a nonzero expectation for $\beta>0$ if $\chi(AB)\ne0$. It tends to $\chi(AB)$ at large coupling. Count such side interactions in the core and retest the factorial cost. This leaves averaged cancellations open. See [the one-link test](../work/2026-12-25/b29/wilson-tests.md#3-one-transverse-plaquette-breaks-a-deletion-argument).

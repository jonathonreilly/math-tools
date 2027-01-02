---
name: Combining stopped gains with a running clock
does: Convert an increasing upper compensator into a pathwise maximal comparison with one bounded-variation integrand.
use_when: A level argument needs simultaneous control without averaging an uncountable collection of stochastic gains.
kind: bound
field: Martingale inequalities
status: proved
checked: I checked the level change of variables, constants and tangent argument.
source: https://arxiv.org/pdf/2612.35867v1 Theorems 4.1 and 5.1, PDF pp. 11–13
found: 2026-12-26
---

## Statement

**PROVED** (pathwise form). On a compact time interval let continuous real \(U,A,N\) start at zero, \(U,A\ge0,\ A\) nondecreasing, \(U\le A+N\), \(V_t=\max_{s\le t}U_s\). Suppose \(F\) is continuous increasing on \([0,\infty)\), positive and \(C^1\) on \((0,\infty)\), \(F(0)=0,\ xF'(x)\le bF(x)\) with \(0<b<1\). Put
\[
 \Theta=V\vee(A/b),\quad g_\epsilon(x)=\int_{\max(x,\epsilon)}^\infty F'(\lambda)\,d\lambda/\lambda .
\]
For \(\epsilon>0\), at every \(t\),
\[
 F(V_t)\le \frac{b^{-b}}{1-b} F(A_t)+F(\epsilon)+\int_0^t g_\epsilon(\Theta_s)\,dN_s .
\]
The last term is defined by integration by parts with continuous bounded-variation integrand. If \(U=A+N\), \(F\) concave and \(xF'(x)\ge aF(x)\), \(0<a\le b\), then also
\[
 F(A_t)\le a^{-b}(F(V_t)+F(\epsilon))-\int_0^t F'((V_s+\epsilon)/a)\,dN_s .
\]

## Why it works

**CHECKED.** Stop at the first \(\Theta=\lambda\). For the indicator of \(V_t\ge\lambda\) charge the indicator of \(A_t\ge b\lambda\) plus \((A_t\wedge b\lambda+N_{t\wedge\tau_\lambda})/\lambda\). At an uncovered crossing \(U\) attains the level. Otherwise the stopped numerator is nonnegative. Integrate against \(F'\) above \(\epsilon\). Changing levels using the Stieltjes measure of the clock gives the displayed gain, since plateau levels are null. From \(F(rx)\le r^b F(x)\) for \(r\ge1\), the tail integral above \(x\) is at most \(bF(x)/[(1-b)x]\). This gives the constant.

For the reverse bound put \(z=(V+\epsilon)/a,\ w=F'(z)\). The variation of \(w\) is supported on \(U=V\), so \(\int w\,dU\le a F(z_t)\). Use \(w_t A_t\le\int w\,dA\) in the tangent inequality at \(z_t\). The extra \(aF(z_t)\) is absorbed by \(z_tF'(z_t)\).

## Limits

**ARGUED.** An expectation comparison requires that the gains be removable, for example bounded martingale \(N\) on a fixed horizon. The paper uses its instant-enforcement assumptions instead. A jump can overshoot a level. The factor diverges as \(b\uparrow1\).

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** Possible diagnostic on a continuous martingale exposing block data. A fractional moment cannot alone control a partition function. Test a spike of height \(L\) with probability \(1/L\). Its first moment stays one although every positive subunit moment vanishes in the limit. No direct pressure use.

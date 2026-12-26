---
name: A plateau and two power laws before an exponential tail
does: Make an adjoint multiplier arbitrarily small on a fixed interval while retaining a prescribed sharp exponential cost far out.
use_when: An integrated differential inequality must pay a derivative square near infinity without exhausting a fixed budget at its inner boundary.
kind: multiscale
field: Geometric analysis
status: proved
checked: Codex checked the integrating factor, backwards propagation of terminal flux, strict numerical margins and order of parameter choices.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/De-Giorgis-conjecture-in-dimension-eight-September-26-2026/article.pdf Part III §9.3, construction of the multiplier in M6 and §9.5, order of absorption
found: 2026-12-26
---

## Statement

**PROVED** Fix \(0<\kappa\le\sqrt2,\ C\ge0,\ \gamma>0\), and \(a>0\) so large that \(e^{C/(\gamma a^\gamma)}=F_0<1.001\) and \(1.53/a<\kappa/2\). For \(t_*\ge a\) finite and \(\epsilon,\eta>0\), there exist \(t_0>t_*\) and positive nonincreasing locally Lipschitz \(f\) on \([a,\infty)\) equal to one through \(t_*\). Put
\[
 B(t)=1+Ct^{-\gamma}+.01\,\mathbf1_{t\ge t_0},\quad
 p(t)=\exp\int_a^t B(u)\,du/u,\quad P(t)=p(t)^{-1}\int_t^\infty p(u)f'(u)^2\,du .
\]
Then \(-P'=f'^2+BP/t\) a.e., \(\sup_{[a,t_*]}P\le\eta\), and
\[
 tP\le .79 f^2\ (t<t_0),\qquad
 P\le(\kappa/4+.001) f^2,\quad t^3 f^2\le\epsilon\ (t\ge t_0).
\]
Also \(e^{-\kappa t}\le f^2\le C_f e^{-\kappa t}\) and \(\int_t^\infty P\le C_f f(t)^2\) for some finite \(C_f\).

## Why it works

**CHECKED** Choose \(s\ge t_*\). Use \(f=1\) up to \(s\), a power \(t^{-\mu}\) to \(b\), a power \(t^{-k}\) to \(T\), then \(e^{-\kappa(t-T)/2}\), matching values continuously. Here \(k=1.53,\ s<b<t_0<T\), with \(\mu>0\) very small. For \(u\ge t\), \(p(u)/p(t)\le F_0(u/t)^{1.01}\). Integration over the main power range gives
\[
 P(t)/f(t)^2\le F_0\left(\frac{k^2}{(2k-.01)t}
        +Q_T(T/t)^{1.01-2k}\right),\quad Q_T=P(T)/f(T)^2 .
\]
The first coefficient including \(F_0\) is below .77. On the tail \(P/f^2\le(\kappa^2/4)/(\kappa-(1.01+CT^{-\gamma})/T)\), where \(T\) in this denominator is the chosen endpoint. Thus \(Q_T\le\kappa/4+o(1)\). The terminal contribution to \(tP/f^2\) is uniformly tiny on \([b,t_0]\) when \(T\) is chosen last.

Before \(b\) the extra .01 drift is absent. The bound on \(tP/f^2\) there is \(F_0\) times a convex combination of \(\mu/2\) and \(bP(b)/f(b)^2\) with terminal weight \((t/b)^{2\mu}\). Thus take \(\mu\) small, then \(b/s\) large. On the plateau \(tP(t)\le F_0sP(s)\), as small as required. Now choose \(t_0\) large since \(3-2k<0\), and finally \(T\) large. The fixed excess \((F_0-1)\kappa/4<.000354\) leaves room for all tail errors. The logarithmic decay rate of \(f\) is at most \(\kappa/2\), giving the lower exponential bound. The two upper comparisons follow from the exact tail and compactness.

## Limits

\(C_f\) may be enormous. The paper absorbs the small derivative coefficient before spending \(C_f\) on a lower-order cutoff error. A coefficient that multiplies \(C_f\) in the main absorption can invalidate the construction. A single slow power cannot make \(t^3 f^2\) small.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), untested as an auxiliary weight. If a scale inequality charges the derivative of a slab cutoff and a \(1/t\) drift, try a flat inner region to preserve the measured core. Reject it if the drift correction is not integrable in \(d\log t\), or if the long terminal length must fit inside a prescribed physical radius. No such Wilson inequality is established.

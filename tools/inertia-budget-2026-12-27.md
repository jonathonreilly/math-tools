---
name: Positive inertia with a clipped Gram correction
does: Bounds the squared Hilbert–Schmidt norm from the positive index of a remainder and the local geometry of a signal.
use_when: A signed matrix has few positive nuisance directions but a large negative part and clustered good columns.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex — projection proof, old bound and window accounting by hand
source: https://hexagonmath.org/2612.09718v2 §10, inertia inequality. Also https://hexagonmath.org/2612.09715v1 §4, five-site lemma and appendix on its certificate. Earlier https://arxiv.org/abs/2608.13637v2 §§3–4
found: 2026-12-28
---

## Statement

PROVED. For finite Hermitian $A=P+Q$, $P=VV^*\ge0$, $G=V^*V$, $b\ge n_+(Q)$ counting strictly positive eigenvalues, and $c>0$, put $\phi_c(t)=t^2-(t-c)_+^2$. Then
$$\operatorname{tr} A^2\ge 2c\operatorname{tr}Q-c^2 b+\operatorname{tr}\phi_c(G).$$
For $0<a\le c$ one may replace the last term by $2a\operatorname{tr}P-a^2\operatorname{rank}P$. In particular with $a=1,c=2$ recover $\operatorname{rank}P\ge 2\operatorname{tr}P+4\operatorname{tr}Q-4b-\operatorname{tr}A^2$. If $\operatorname{tr}P+2b\le N$ this gives $\operatorname{rank}P\ge 4\operatorname{tr}A-2N-\operatorname{tr}A^2$. For $P$ built from $s$ positive rank-one terms of trace at most one with $s+2b\le N$, also $2(s+b)\ge4\operatorname{tr}A-N-\operatorname{tr}A^2$.

PROVED in the lower-degree paper, §4. For distinct real sites $y_i$ set $G_{ij}=\sqrt{m_im_j}\int_{-1/2}^{1/2}(1+\sum_{j'=1}^4 a_{j'}\cos(2\pi j'v)) e^{-2\pi iv(y_i-y_j)}\,dv$ with $a=(.220,-.035,.015,-.008)$. Use either $c=2$ with all $m_i=1$, or $c=3.35$ with $m_i\in\{1,2\}$. Then
$$\operatorname{tr}\phi_c(G)\ge\sum_i(m_i^2+.009265)-.004520\,\operatorname{diam}Y-4(.009265),$$
with empty diameter zero.

## Why it works

CHECKED alternate proof. Write $Q=Q_+-Q_-$ with orthogonal parts. Drop $2\operatorname{tr}PQ_+$ and complete squares at $c$ on the range of $Q_+$. Set $D=\min(P,cI)$ by spectral calculus. Expanding the square of $P-Q_--D$ bounds $\operatorname{tr}(P-Q_-)^2+2c\operatorname{tr}Q_-$ below by $\operatorname{tr}(2DP-D^2)$ since $D\le cI$. This equals the clipped term. Taking $D=a\,\mathrm{supp}(P)$ gives the old bound. Conjugate pairs $uv^*+vu^*$ cost at most one positive direction each by restriction to $u^\perp$.

PROVED window method. Peel disjoint pairs with separation below $.85$. Convexity allows pinching to these pairs and the separated remainder. A squared overlap of $.07$ gives at least $.14$ excess on each pair even after clipping by comparison to the smaller spread. A Fourier majorant bounds the remaining spectrum by $c$. Sum over five consecutive sites. CHECKED the gap weights $.001,.00126,.00126,.001$ total $.00452$ and the pair weights total two per lag, exactly the off-diagonal allowance. At most four sites lose their bonus.

## Limits

The continuum five-site inequality and Fourier majorant use source certificates, not replayed. The higher-degree paper separately uses CITED longer-window estimates. No check of trace formulas or prime sums. Orthogonal projections $P$ and $Q/2$ attain the older bound. The clipped correction saves precisely the local spectral information discarded by one tangent.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Failed as a direct gap criterion. Append one soft mode to a growing projection. The normalized moments change by a vanishing amount. Try only when an unnormalized excess and a small nuisance index are independently available.
- Riemann hypothesis (2026-12-28). ARGUED, open for counting simple critical zeros. Even density one permits exceptions.

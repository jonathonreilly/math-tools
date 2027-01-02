---
name: Truncated variation through a causal reflected path
does: Approximate quadratic variation by a weighted variation with explicit martingale error and one-sided bounded remainder.
use_when: The tolerance can change adaptively and initial-value bias cannot be ignored.
kind: comparison
field: Stochastic analysis
status: proved
checked: I checked the support signs, the bracket and both remainder constants.
source: https://arxiv.org/pdf/2612.35867v1 Lemma 7.1 and Theorems 7.2, 8.1, PDF pp. 16–19
found: 2026-12-26
---

## Statement

**PROVED** in the source's model-free calculus. **CHECKED** in the following ordinary setting. Let \(X\) be a real continuous local martingale with bracket \(Q\), and \(\epsilon>0\) continuous adapted. Use the continuous adapted locally bounded-variation regulator \(Y\), \(Y_0=X_0\), with residual \(Z=X-Y\in[-\epsilon/2,\epsilon/2]\), increasing only at the upper edge and decreasing only at the lower edge (these support conditions refer to \(Y\)). Then
\[
 \int_0^t\epsilon_s\,d\mathrm{Var}(Y)_s
 =Q_t+M_t-Z_t^2,\qquad M=2\int Z\,dX,\quad [M]_t\le\int_0^t\epsilon_s^2\,dQ_s .
\]
For constant \(c>0\) put \(\mathrm{TV}^c_t(X)=\sup_\pi\sum_{[u,v]\in\pi}(|X_v-X_u|-c)_+\) over finite partitions of \([0,t]\). Then
\[
 c\,\mathrm{TV}^c_t(X)=Q_t+M_t-R_t,\qquad 0\le R_t\le3c^2/4 .
\]

## Why it works

**CHECKED.** The support of each variation measure gives \(2Z\,dY=\epsilon\,d\mathrm{Var}(Y)\). Apply the square identity to \(Z\) with \([Z]=Q\). The error bracket is \(4\int Z^2\,dQ\). For constant width the **CITED** play minimization theorem identifies truncated variation with minimal variation in the tube for a free initial value. Imposing \(Y_0=X_0\) costs at most \(c/2\) by changing just the competitor's first value. Thus \(R=Z^2+c(\mathrm{Var}(Y)-\mathrm{TV}^c)\) costs at most \(c^2/4+c^2/2\).

## Limits

**CITED.** Existence uses the two-sided Skorokhod map. Width must stay positive on each compact interval. There is no claim of the same truncated-variation formula for varying widths. Taking expectations of a local martingale requires integrability or appropriate stopping.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A scale-indexed pressure need not be a continuous martingale. Even if interpolated, first test whether its finite-variation drift contributes at order one.

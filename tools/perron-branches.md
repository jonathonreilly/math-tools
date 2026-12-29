---
name: Charging indirect branches to a Perron deficit
does: Bounds the number of off-path attachments away from a Perron maximum and the loss in root amplitude.
use_when: A tiny adjacency gap suggests two nearly decoupled tree components with branching concentrated at their far ends.
kind: bound
field: Spectral graph theory
status: proved
checked: Codex rederived the moved-edge cost, off-path mass and normalized root bound. The finite comparator search was not run.
source: https://doi.org/10.5281/zenodo.25648819 §§1–4, equations (1)–(4), pp. 1–4
found: 2026-12-26
---

## Statement

**PROVED.** In a finite tree of adjacency radius \(r=t+t^{-1}>2,\ t>1\), normalize a positive Perron vector \(x\) to one at a maximum \(w\). Mark a root \(a\) at distance \(D\). Of the \(m\) vertices off their path, let \(b\) be those not adjacent to \(w\). Then
\[
 (1-1/t)b\le m-1-t^2,\qquad
 \sum_{\rm off}x_i^2\le M=\min\{m,(m+(r+1)b)/r^2\}.
\]
For \(L\ge r\) set \(P_{-1}=0,P_0=1,P_{j+1}=LP_j-P_{j-1}\). The unit Perron root coordinate \(\alpha=x_a/\|x\|_2\) satisfies \(\alpha^{-2}\le\sum_{j=0}^D P_j^2+MP_D^2\).

## Why it works

**CHECKED.** Test against \(y_j=t^{-j}\) down the path from \(w\) and \(1/r\) elsewhere. Reattach each off-path child \(c\) of \(p\ne w\) directly to \(w\), giving adjacency \(A_0\). Each move gains \((1-y_p)x_c+(1-x_p)/r\ge(1-y_px_p)/r\ge(1-1/t)/r\) in the mixed pairing since \(rx_c\ge x_p\). The whole gain equals \(x^\top(A_0-rI)y=m/r+1/t-r-t^{-D-1}x_a\), including \(D=0\). Multiply through by \(r\).

In \(r\sum_{\rm off}x_c^2\) count child-parent products once and those with an off-path parent again. The second sum is at most \(b\), the first times \(r\) is at most \(m+b\) by expanding \(rx_c\). From \(a\) each path value is at most \(P_j x_a\) because subtracted branches propagate with nonnegative recurrence coefficients. In particular \(1\le P_D x_a\).

## Limits

For an edge separating two such components with radii at least the tree's second eigenvalue, the equal-weight trial gives gap at least \(\alpha_1\alpha_2\). Tiny root coordinates can still make the gap exponentially small. The branch inequality requires \(r>2\).

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), no direct use.** The mixed test depends on exact tree rerouting. A square permits multiple parents and destroys the accounting. The adjacency gap bound also deteriorates on long paths.

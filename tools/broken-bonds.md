---
name: Resolvent repair of weak and missing bonds
does: Control soft kinetic energy on a complete line from a damaged line with sparse weak links and endpoint penalties.
use_when: Sparse cheap jumps spoil a direct gradient comparison but the observable only needs low energies.
kind: comparison
field: Many-body spectral theory
status: proved
checked: CHECKED by Codex by reconstructing the ramps, endpoint subtraction and scale costs
source: https://hexagonmath.org/2612.07051v1 §5, line proposition, steps 1–2
found: 2026-12-26
---

## Statement

PROVED. On \(\mathbb Z\) or a cycle of length \(L\ge4l\), let \(Dg(n)=g(n+1)-\pi_n g(n)\) for Hilbert-valued square-summable \(g\), \(|\pi_n|=1\). Partition bonds into free, weak and deleted. Weak left endpoints have mutual distance at least \(l\ge2\). Let \(0<w\le1,\ \Lambda,\beta>0,\ 0<\delta<1/8\). For a universal sufficiently large \(C\), if \(wl\ge C/\delta^2,\ \Lambda l^2\le1,\ \beta\ge C\sqrt\Lambda/\delta^2\), then
\[
 \sum_{\rm free}\|Dg\|^2+w\sum_{\rm weak}\|Dg\|^2+
 \beta\sum_{\rm deleted\ ends}\|g(n)\|^2
 \ge(1-C\delta)\langle g,\varphi(D^*D)g\rangle,\qquad
 \varphi(t)=\Lambda t/(\Lambda+t).
\]
Count an endpoint once per incident deleted bond, or adjust the universal constant.

## Why it works

CHECKED. The right-hand form before the prefactor is the minimum of \(\|Dh\|^2+\Lambda\|g-h\|^2\) by completing the square. Gauge each local interval separately. On opposite sides of each weak jump \(J\) add \(J/2,-J/2\) at its endpoints, tapering linearly over \(\lfloor l/2\rfloor\) steps and stopping across deletions. Supports are disjoint. With a \(1+\delta\) factor on free gradients the extra cost is \(O((1/(\delta l)+\Lambda l)\sum\|J\|^2)\). Modified endpoint mass is \(O((\beta^{-1}+w^{-1})E)\) for original cost \(E\).

Cut at deletions. On segments of at most \(2s\) bonds, \(s=\lceil\Lambda^{-1/2}\rceil\), subtract the linear interpolant of the endpoint values, setting singletons to zero. The gradient loses precisely the squared net displacement divided by segment length on nonsingletons. On longer intervals subtract separate end ramps of length \(s\). All deleted edges now have zero difference. The extra cost is \(O(\sqrt\Lambda(\beta^{-1}+w^{-1})E/\delta)\). Both errors are \(O(\delta E)\) under the hypotheses.

## Limits

ARGUED. The conclusion saturates at energy \(\Lambda\). Missing links without endpoint control can support distinct segment constants at zero cost. I did not audit the Hubbard spin reduction or the headline numerical constant.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Worth testing only on a covariant difference form independently linked to the transfer estimate. The same local construction works with unitary parallel transport since a cut interval has no holonomy. Use \(l\) of fixed physical size, \(\Lambda\asymp l^{-2}\) in lattice units. Reject if weak links can cluster or the deleted-end penalty is absent. No such uniform Wilson form comparison is known here.

---
name: "Enlarge a box along exceptional bonds"
does: "Finite mean size of strong-bond components gives surface-order expected boundary energy even for infinite-mean couplings."
use_when: "Large random interactions obstruct a boundary comparison while the observable can be probed by a bounded perturbation."
kind: bound
field: "Stationary random ferromagnets"
status: proved
checked: "CHECKED by Codex. Checked the covering by boundary clusters and the sign and factor two in the convexity comparison. Did not verify the infinite-volume classification."
source: "https://hexagonmath.org/2612.07432v1 §5, boxes with small boundary energy and convexity"
found: 2026-12-28
---

## Statement

**PROVED.** On \(\mathbb Z^d\) take stationary nonnegative finite edge couplings of range \(r\) in sup norm. For some \(K\ge0\) let \(C_K(x)\), the component of \(x\) using \(J_e>K\), satisfy \(\mathbb E|C_K(0)|<\infty\). For a finite box \(\Lambda\) let \(V_\partial\) be its inside vertices incident to boundary edges and set \(\Lambda'=\bigcup_{x\in\Lambda} C_K(x)\). This is finite almost surely. For internal edges \(E\) and crossing edges \(\partial\),
\[
 \mathbb E\!\left[|E(\Lambda')\setminus E(\Lambda)|+
 \sum_{e\in\partial\Lambda'}J_e\right]\le
 (1+K)(2r+1)^d |V_\partial|\,\mathbb E|C_K(0)|.
\]
No edge moment or independence is required.

## Why it works

**CHECKED.** All crossing bonds now cost at most \(K\). Every added vertex was reached through a vertex of \(V_\partial\). Each counted edge has an endpoint in the union of those boundary clusters. Sum their sizes with the degree bound and use stationarity.

**PROVED.** For Ising spins choose \(a_e=\min(J_e,1)\), and deform \(J_e\) to \(J_e-sa_e\) on this fixed domain. Write \(f_\eta,f_0\) for the log partition functions with fixed exterior spins and with free boundary, respectively. Convexity and the crossing energy bound give, for \(0<\delta<1\),
\[
 -f_\eta'(0)\ge [f_0(0)-f_0(\delta)]/\delta
 - (2/\delta)\sum_{e\in\partial\Lambda'}J_e .
\]
The derivative weights added internal edges by at most one. Divide by volume first, take large boxes at fixed \(\delta\), then use a fixed inner comparison box for continuity as \(\delta\downarrow0\), and finally enlarge that inner box. The last comparison uses **CITED** ferromagnetic correlation inequalities.

## Limits

**CHECKED.** Almost-sure finiteness without an integrable cluster size gives no displayed expected bound by this argument. A boundary selected afresh for each perturbation cannot simply be differentiated in this way.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, failed as a direct estimate.** The four-dimensional cost is of order \(D^3\) even with fixed cluster susceptibility. The target allows an absolute error \(0.01\). Use only after a separate cancellation removes surface terms. The Wilson action has deterministic coupling, so the proposed exceptional blocks would themselves need a proved stationary law.

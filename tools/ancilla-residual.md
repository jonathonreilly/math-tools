---
name: Certifying a projection residual from the selection rate
does: Infer the reference component left in a coherent subtraction from an ancilla count and a known overlap magnitude.
use_when: One can prepare both branches coherently but measuring the data register during each phase trial is expensive.
kind: construction
field: Quantum algorithms
status: proved
checked: Codex derived the leakage ratio and checked the zero and unit overlap cases.
source: https://arxiv.org/pdf/2612.40595#page=21 Eqs. (113)–(127), pp. 21–22 and §5.7
found: 2026-12-26
---

## Statement

**PROVED** in the ideal circuit. Let \(\psi,\phi\) be unit vectors with \(\langle\phi|\psi\rangle=r e^{i\theta}\), known \(0<r<1\). Prepare \((|0\rangle\psi+|1\rangle e^{i\gamma}\phi)/\sqrt2\) using a common phase reference. Rotate the ancilla by \(R_y(2\arctan r)\) and select zero. If its probability is \(p(\gamma)\), the squared overlap of the normalized output with \(\phi\) is
\[
 1-\frac{p_*}{p(\gamma)},\qquad p_*=\frac{1-r^2}{2(1+r^2)}.
\]
At the minimum \(p=p_*\) the output is the normalized orthogonal component. Exact calibration from \(\gamma=0\) gives \(\cos\theta=(1+r^2)(1-2p(0))/(2r^2)\). Test the two signs of the arccosine.

## Why it works

**CHECKED.** The zero branch is \((\psi-r e^{i\gamma}\phi)/\sqrt{2(1+r^2)}\). Its orthogonal part contributes the fixed mass \(p_*\), so the excess probability is entirely leakage. In particular an upper bound \(p\le p_*+\epsilon\) gives leakage at most \(\epsilon/(p_*+\epsilon)\).

## Limits

At \(r=0\) skip projection. At \(r=1\) the desired state does not exist. Small \(r\) makes phase recovery ill-conditioned, while \(r\) near one makes postselection rare. An estimate of \(r\) with error changes the formula. No noisy-circuit guarantee or sampling cost was verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a gap criterion. Removing a known vacuum from a single trial state gives no bound on the supremum over its complement. Adding a low-energy vector perpendicular to both prepared states leaves every ancilla probability unchanged.

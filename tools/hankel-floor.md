---
name: "Hankel saturation against a persistent average"
does: "Exclude reflection positivity from a local exponential fit and a nonzero long-time average."
use_when: "A fitted covariance has an exact one-rate window but the model retains a stationary floor."
kind: counterexample
field: "Euclidean fields and stochastic processes"
status: proved
checked: "CHECKED by Codex. Derived the null-row propagation and an approximate bound from the Gram inequality."
source: "https://hexagonmath.org/2612.07370v1 § Feedforward Obstructions, distributed-frequency theorem, and § Finite-Width Reversible Recurrent Telegraph NNFT"
found: 2026-12-28
---

## Statement

**PROVED.** For integer \(N\ge1\), probability law \(\rho\) on \(\mathbb R\), let \(A(t)=\int |1-2\{|b|t\}|\,d\rho(b)\) with braces denoting fractional part, \(G(t)=A(t)^N/2\). Its Cesàro liminf at infinity is at least \(2^{-N-1}\). If \(G(t)=e^{-t}/2\) throughout \((0,2v_0)\) for \(v_0>0\), the kernel \(G(s+t)\) on positive times cannot be positive semidefinite.

**CHECKED** general test. For a real positive semidefinite Hankel kernel and real \(q\), all \(s,u,v>0\) satisfy
\[
 |G(s+v)-qG(s+u)|^2\le G(2s)\,[G(2v)-2qG(u+v)+q^2G(2u)].
\]
Thus a positive Cesàro floor excludes any exact initial \(ce^{-mt}\) window with \(m,c>0\).

## Why it works

**CHECKED.** Use Gram vectors and take the difference of the \(v\) vector and \(q\) times the \(u\) vector. For \(0<u<v<v_0,\ q=e^{-m(v-u)}\) the squared norm vanishes. Propagate forward in steps \(v-u\) from the known interval \((u,v]\), including its right endpoint. For nonzero frequency the average of one triangle wave is \(1/2\), and zero frequency contributes 1. Bounded convergence then Jensen gives the floor.

## Limits

An approximate fit gives only an additive error. A slower mode of tiny weight can survive. The model's different reversible telegraph construction has the same two-point exponential at all widths, yet its connected fourth moment across a middle time gap \(t\) decays like \(e^{-2t}\) even for one spin with no level 2. **CHECKED** the adjacent pairing cancels the raw four-point moment, leaving the two crossed pairings. No fit or author formalization replayed.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, useful falsifier.** Test a proposed one-mode closure of a centered Wilson loop by the minor at two positive times. Positive determinant kills exact closure. With almost zero determinant insert a weakly coupled extra slow mode before inferring a gap. This abelian-compatible diagnostic cannot itself supply nonabelian decay.

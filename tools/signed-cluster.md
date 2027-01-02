---
name: Signed defect of two almost antipodal clusters
does: Control a signed one-body moment by a positive cross-cluster distance defect after aligning the reference axis.
use_when: Taking a positive part too early loses the cancellation between two concentrated pieces.
kind: comparison
field: Bounded additive noise
status: proved
checked: CHECKED by Codex by expanding the pair integral and checking both signs of the second moment coefficient
source: https://hexagonmath.org/2612.09476v2 Lemma 28 p. 14
found: 2026-12-29
---

## Statement

PROVED. Let P be a centered law in the closed Euclidean ball of radius \(1+\xi\le L\le2-\xi,\ 0<\xi\le1/2\). Set \(\delta=(\xi/8)^2\). Disjoint sets A,B have masses \(\alpha,\beta\) within \(\delta\) of \(L/2,(2-L)/2\) respectively. Suppose for unit e that \(\int_A\|z-(L-2)e\|^2dP\le T\le\delta\). Some unit u satisfies \(\|u-e\|^2\le64T/\xi^2\) and
\[
 2\beta\int_{A\cup B}(1-\|z-(L-1)u\|^2)dP(z)
 \le \int_{A\times B}(4-\|y-x\|^2)_+\,dP(x)dP(y).
\]

## Why it works

Set \(ru=-\int_A z\,dP,\ r>0\). Its distance to \(\alpha(2-L)e\) is at most \(\sqrt T\), giving the direction bound as \(\alpha(2-L)\ge\xi/4\). Use X,Y for the squared errors on A,B about \((L-2)u,Lu\) integrated without normalization, and \(K=\int_B(L-\langle z,u\rangle)dP\). Then \(0\le Y\le2LK\). Before taking the positive part, right minus left is
\(\beta X+(2\beta-\alpha)Y+2(\alpha L-2\beta+r)K\).
The K coefficient is nonnegative since \(\alpha L-2\beta+r\ge2(\alpha-\beta)-\xi/8\). If the Y coefficient is negative use its upper bound, leaving \(2[2\beta(L-1)+r]K\) besides \(\beta X\).

## Limits

The left integral must remain signed. Centering identifies its whole-law counterpart with \(L(2-L)-E\|Z\|^2\). Uncovered mass still needs a separate estimate. I did not check the rest of the threshold proof.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct application seen. An aligned mean is gauge-dependent for raw links. Haar averaging kills it before the proposed axis can be chosen.

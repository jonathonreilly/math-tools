---
name: Capping a noncommuting order majorant
does: Replaces an oversized positive majorant of both signs of a contraction by a bounded one at explicit additive cost.
use_when: A dual witness fits empirical data and must be reused against its unknown mean.
kind: bound
field: Operator inequalities
status: proved
checked: Codex checked feasibility without commuting the operators and the empirical transfer
source: https://hexagonmath.org/2612.05869v1 §5.3, Lemma 9, equations (17)–(18), p. 12
found: 2026-12-22
---

## Statement

PROVED · In a unital von Neumann algebra let \(P=P^*,\ \|P\|\le1,\ X=X^*\ge\pm P\). For \(H\ge2\),
\[
 Y=X(I+X/H)^{-1}+I/(H-1)
\]
still satisfies \(Y\ge\pm P\), \(\|Y\|\le H+1\), and \(Y\le X+2I/H\). For unit \(\psi\) and positive contraction \(R\) in the commutant, minimize \(\langle\psi,XR\psi\rangle\) over feasible \(X\), calling the infimum \(v(R)\). Fit a feasible minimizer \(\widehat X\) capped at \(H+1\) to the average of \(r\) independent commutant positive contractions of mean \(R\) (take finite-support samples). Then
\[
 E\langle\psi,\widehat X R\psi\rangle\le v(R)+2/H+2(H+1)/\sqrt r .
\]

## Why it works

CHECKED · \(X\ge0\) by addition. The quadratic form of the resolvent term at \(v\) is \(\inf_w\{\langle w,Xw\rangle+H\|v-w\|^2\}\) by completing the square. For \(D=\pm P,\ d=v-w\), expand \(\langle v,Dv\rangle\) about \(w\) using \(2\Re\langle d,Dv\rangle-\langle d,Dd\rangle\). Bound it above by \(\langle w,Xw\rangle+H\|d\|^2+\|v\|^2/(H-1)\). Take the infimum. The upper bounds follow by scalar functional calculus. Capped minimizers exist by weak operator compactness. Changing the objective to its sample version and back costs at most twice the cap times \(\|(\widehat R-R)\psi\|\), whose expected square before multiplying by the cap is at most \(1/r\).

## Limits

An ordinary spectral cutoff on \(X\) can lose the two order inequalities. The sampling bound concerns a vector objective with a fixed \(P\). I did not check all applications of the duality in the communication protocol.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open as a way to regularize a positive transfer comparison without changing its sign. First test whether the cost \(2/H\) is paid once under a normalized boundary state or once per cell or representation. The latter defeats a fixed cap. This lemma supplies no small starting objective.

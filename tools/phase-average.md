---
name: Flattening coherent errors by two-sided phase averaging
does: Turns normalized trace overlap into a uniform scalar multiplying a target matrix.
use_when: The reference and target have flat entries and the change of phase admits a cheap separated representation.
kind: comparison
field: Quantum algorithms
status: proved
checked: Codex verified the phase identity, normalization and remainder bound
source: https://hexagonmath.org/2612.05861v1 §IV.B–D, Lemmas IV.1–2 and Appendix C
found: 2026-12-22
---

## Statement

PROVED · Let \(V_{vu}=e^{i\Phi(u,v)}/\sqrt N\), \(F_{yx}=e^{2\pi ixy/N}/\sqrt N\) on cyclic indices. For any matrix \(A\), draw independent uniform \(a,t\), put \(u=x+a,\ v=y-t,\ R(i,j)=2\pi ij/N-\Phi(i,j)\). Then
\[
 E\!\left[e^{i[\Phi(x,t)-\Phi(a,v)+R(u,v)+R(x,t)-R(a,v)]}A_{vu}\right]
 =N^{-1}\operatorname{tr}(V^*A)F_{yx}.
\]
If \(V=PD,\ A=P(D\odot 1_E)\) with \(P,D\) unitary and a binary entry mask, the scalar is the probability of \(E\) on uniform input and output sampled from \(|D_{vu}|^2\).

## Why it works

CHECKED · Use \(xy-uv=xt-av\) modulo \(N\). Each \((u,v)\) occurs once. The normalized sum of the demodulated amplitudes is the trace factor. Cancel \(P^*P\) to see the probability. In the source the mask tests controls that could change when gates are reordered. Carry the average in an auxiliary register and project back to the uniform state. Small joint phases can be handled by separating Taylor monomials into input and output factors. For real phase of magnitude at most \(r\), truncation after order \(d\) costs at most \(r^{d+1}/(d+1)!\) pointwise.

## Limits

The identity says nothing about the original worst-case error or the cost of implementing the correction. Taking a classical mixture of output distributions loses phase. A small scalar is expensive to amplify. I did not verify the resource counts, coherent correction or lower bound.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use seen. Haar averaging can isolate a scalar on an irreducible sector, but the transfer kernels lack flat modulus and the pressure needs all multiplicities.

---
name: Flattening coherent errors by two-sided phase averaging
does: Converts trace overlap into an exact scalar or packs unequal Fourier overlaps into many accurate outputs.
use_when: The target is flat, its shift phases separate, and different output blocks have different accuracies.
kind: comparison
field: Fourier analysis and linear circuits
status: proved
checked: CHECKED by Codex via the character ratio, variance, floor losses and cyclic normalization.
source: https://hexagonmath.org/2612.08182v2, Section Unequal accuracies and the number of states, Packing copies, and https://hexagonmath.org/2612.05861v1 §IV.B–D, Lemmas IV.1–2 and Appendix C
found: 2026-12-26
---

## Statement

PROVED. Let \(D=\bigoplus_{j=1}^J H_j\), where each \(H_j\) is a unitary Fourier transform or inverse for a finite abelian group of order \(N\ge2\), \(J\ge1\), \(n=JN\). For any complex \(n\times n\) matrix \(M\), use block rows \(D_j,M_j\), Frobenius norms and inner products conjugate linear on the left. Put
\[
 f_j=\frac{|\langle D_j,M_j\rangle|^2}{N\|M_j\|^2},\quad
 F=J^{-1}\sum_j f_j>0,\quad K=\lceil2^{34}/F\rceil ,
\]
taking zero for a zero row block. There are \(b\ge2^{-34}KFJ\) transforms from this list, allowing repetition, with direct sum \(D'\) of order \(h=bN\), and matrices \(U_l:h\times n,\ V_l:n\times h\) with at most one nonzero per column of \(U_l\) and per row of \(V_l\), such that
\[
 \left\|\sum_{l=1}^{K} U_l M V_l-D'\right\|_F\le2^{-16}\sqrt h.
\]

PROVED (earlier cyclic form, 2612.05861). For any complex \(N\times N\) matrix \(A\), \(V_{vu}=e^{i\Phi(u,v)}/\sqrt N\) with real phases and \(F_{yx}^{\rm cyc}=e^{2\pi ixy/N}/\sqrt N\), take independent uniform cyclic shifts \(a,t\), \(u=x+a,\ v=y-t,\ R(i,j)=2\pi ij/N-\Phi(i,j)\). Then
\[
 \mathbb E[e^{i(\Phi(x,t)-\Phi(a,v)+R(u,v)+R(x,t)-R(a,v))}A_{vu}]
 =\operatorname{tr}(V^*A) F^{\rm cyc}_{yx}/N .
\]
If \(V=PD_0,\ A=P(D_0\odot1_E)\) with both factors unitary, the scalar is the probability of the entry mask \(E\) for uniform input and output drawn by squared modulus in \(D_0\).

## Why it works

CHECKED. The cyclic identity follows by \(xy-uv=xt-av\bmod N\) and enumerating each pair once. Cancel \(P^*P\) for the mask. A joint real phase bounded by \(r\) has exponential Taylor remainder at most \(r^{d+1}/(d+1)!\) after order \(d\), useful if the terms separate.

Write \(H(x,y)=\chi(x,y)/\sqrt N\) in character coordinates. Independent uniform translations by \(a,c\) are corrected by \(\overline{\chi(x,c)\chi(a,y)\chi(a,c)}\), a product of input and output factors. Independent random signs shared by the two ends of each block kill all cross-block means. The diagonal mean is \(\lambda_j H_j\), where \(\lambda_j=\langle D_j,M_j\rangle/N\). For each \(f_j>0\) independently divide the \(K\) copy slots into full lengths \(k_j=\lceil 2^{32}/f_j\rceil\). Give each full set a distinct signal, zero unused slots, average divided outputs with divisor \(\lambda_j\). Each copy routes any entry at most once. Since \(\|M_j\|^2/|\lambda_j|^2=N/f_j\), independent copies give squared error in expectation at most \(N(1/f_j-1)/k_j\) per signal. Sum before fixing the random choices. Floors cost at most \(J\), so \(b\ge KFJ/(2^{32}+1)-J\), sufficient since \(KF\ge2^{34}\).

## Limits

Leakage must be charged in the full row norm. Thresholding \(2^i\) blocks of fidelity \(2^{-i}\) at one level loses an unbounded factor. The guarantee is Frobenius error after recombination. A sign change in one column already allows overlap \(1-2/N\) at operator distance two. Averaging probabilities loses phase. Small scalars are expensive to amplify. I did not verify either paper’s full resource bounds.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Averaging a gauge orbit could isolate a scalar, but a Wilson kernel has varying modulus and the trace still charges every surviving multiplicity.

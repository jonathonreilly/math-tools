---
name: A trace budget from two times and a matrix of residual overlaps
does: Bound the full excited trace using block compressions and overlap estimates for their errors, without knowing the vacuum.
use_when: Many individually small trial errors might add coherently and a norm estimate alone loses multiplicities.
kind: decay-and-gaps
field: Spectral theory and lattice gauge theory
status: conditional
checked: CHECKED by Codex by hand, including a hidden-state counterexample. Lean 4.37.1 checks finite weighted, calibration and cubic inequalities. No Wilson estimate verified.
source: https://hexagonmath.org/2612.07509v1 observable filtered energy and https://hexagonmath.org/2612.07518v1 contact estimate (C1) as inspiration only. New derivation below. Related LIBRARY tools two-lag-slack.md and probe-trace.md · [TeX 15](../work/15.txt) lines 904, 408 · [TeX 24](../work/24.txt) line 2352
found: 2026-12-27
---

## Statement

CHECKED conditional criterion derived here. Let \(A\ge0\) be compact self-adjoint on a separable Hilbert space, \(A^p\) trace class for an integer \(p\ge1\). For a unit trial \(v\) put \(a=\langle v,Av\rangle>0,\ Q=I-vv^*,\ B=QAQ/a\) restricted to \(v^\perp\). Decompose **all** of \(v^\perp\) orthogonally into finite blocks with inclusions \(J_i\). Set
\[
 M_{ij}=J_i^*BJ_j,\quad C_i=M_{ii},\quad
 R_{ij}=J_i^*B^2J_j-C_iM_{ij}-M_{ij}C_j+\delta_{ij}C_i^2.
\]
Choose positive semidefinite \(D_i\) on the blocks and symmetric nonnegative numbers \(w_{ij}\) with \(\sum_j w_{ij}\le1\) and
\[
 |\langle x,R_{ij}y\rangle|\le w_{ij}\|D_i x\|\|D_j y\|
 \quad\text{for all block vectors }x,y.
\]
If \(h=\sum_i\mathrm{tr}[(C_i+D_i)^p]<\infty\), then, counting eigenvalues with multiplicity,
\[
 \sum_{k\ge2}(\lambda_k(A)/\lambda_1(A))^p\le h,\qquad
 2\log\mathrm{Tr}A^p-\log\mathrm{Tr}A^{2p}\le 2\log(1+h).
\]
Only the times of \(A,A^2\) are used in the input matrices. Subtract \(J_i^*Avv^*AJ_j\) from \(J_i^*A^2J_j\) before dividing by \(a^2\).

## Why it works

CHECKED. Put \(C=\bigoplus C_i,\ D=\bigoplus D_i,\ E=B-C\). The blocks of \(E^*E\) are precisely \(R_{ij}\). On finite sums, twice a product of norms costs at most the sum of the two squares. Both row and column budgets then give \(E^*E\le D^2\). Finiteness of \(h\) makes \(C+D\) bounded and compact, and \(0\le D_i\le C_i+D_i\) makes \(D\) bounded. Extend by density. CITED operator monotonicity of square root gives \(E\le |E|\le D\), so \(B\le C+D\). CITED min–max first on the missing trial direction and then on this majorant gives \(\lambda_{k+1}(A)\le a\lambda_k(B)\le a\lambda_k(C+D)\). Compare eigenvalues before taking powers. Finally \(\lambda_1(A)\ge a\) and \(\mathrm{Tr}A^{2p}\ge\lambda_1(A)^{2p}\).

A practical choice uses \(E_i=BJ_i-J_iC_i\). Suppose normalized cross inner products of \(E_i x,E_j y\) are bounded in modulus by \(h_{ij}=h_{ji}\ge0\) whenever both are nonzero. If \(\sup_i\sum_jh_{ij}\le L,\ L>0\), use \(D_i=\sqrt L\,R_{ii}^{1/2}\), \(w_{ij}=h_{ij}/L\). If interactions vanish except at \(P\) distinct positive index separations, \(L=1+2P\) suffices. Many contacts at the same separation incur no extra row cost.

## Limits

CHECKED falsifier. Take \(A=1\oplus uu^*\), \(v\) the first direction, \(u\) the constant unit vector on \(n\) additional scalar blocks. Then \(C_i=1/n,\ R_{ii}=(n-1)/n^2,\ R_{ij}=(n-2)/n^2\) for \(i\ne j\). Ignoring cross contacts would make the proposed six-power budget tend to zero despite a second eigenvalue one. The normalized row sum is \(n-1\) for \(n\ge2\). The obstruction survives small splitting of the top eigenvalues. This is a sufficient test only. A guessed eigenbasis would put the missing spectral information into the input.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, worth testing. Take the actual positive Wilson transfer \(T\) on each of four rectangles, \(6\mid D,\ A=T^{D/6},\ p=6\), one common coupling. Start with a gauge-invariant trial and group a complete spin-network basis after projection and orthogonalization. Test the lightest winding block as well as local singlets. First reject any proposed envelope if finite block partial sums exceed its allocation or normalized error overlaps violate its row budget. No trial with uniform bounds is known here.
- Calibration (2026-12-27) · CHECKED. As an illustrative sufficient envelope, blocks indexed by \(n\ge1\) of rank at most \(n^2\) and \(\|C_n+D_n\|\le1/(4n)\) give \(h\le4^{-6}\sum n^{-4}\le1/3072\) by integral comparison. The weighted sum of the four doubling costs is at most \(30/3072<1/100\). [Lean](../work/Blocks.lean) checks the finite Schur charge and \(3000\sum b_n\le4^6 L_0\) when \(b_n n^4\le L_0\) after clearing denominators, using the telescoping cubic tail. [Log](../work/Blocks2.log). The envelope is a design target, with no assertion that physical blocks have these ranks or decay. This reduction also applies to U(1), so the decisive distinction must enter in the measured blocks.
- SU(2) winding test (2026-12-27) · CHECKED as a necessary condition for this budget. The following calculation needs no block decomposition. Assume the usual translation-invariant periodic Wilson transfer and set \(v=A\mathbf1/\|A\mathbf1\|\). For spatial direction \(j\) and transverse site \(x\), let \(f_{jx}=v\,\mathrm{Re}\,\mathrm{tr}(W_j(x))/2\), where \(W_j(x)\) goes once straight around that periodic direction. Form the two arrays \(G_j(x)=\langle f_{j0},f_{jx}\rangle,\ H_j(x)=\langle f_{j0},A^2 f_{jx}\rangle\). Take their unnormalized discrete Fourier transforms on the transverse torus. Reject the illustrated envelope if
  \[
  \sum_{j,k:\widehat G_j(k)>0}
  \left(\frac{\widehat H_j(k)}{a^2\widehat G_j(k)}\right)^3>\frac1{3072}.
  \]
  Indeed flipping the central sign of all \(j\)-links crossing a fixed plane leaves every spatial plaquette unchanged and preserves the temporal weight when done on both slices. This commutes with \(A\) and fixes \(v\). Only the matching winding direction changes sign, so these three families are mutually orthogonal and perpendicular to the trial, also after propagation. Fourier summation orthogonalizes translates within a family. On each normalized vector \(u\) the quotient is \(\langle u,B^2u\rangle\). Cube it and use Jensen to bound it by \(\langle u,B^6u\rangle\), then sum and use \(\mathrm{Tr}B^6\le h\). On the cube symmetry alone requires the common zero-momentum ratio \(s\) to obey \(9216s^3\le1\) when defined. [Finite spectral arithmetic](../work/Probe.lean) and [log](../work/Probe1.log). ARGUED, untested on Wilson data. Passing misses neutral excitations and other flux sectors. Failure is specific to this trial and budget.

---
name: "Compression by measured Stinespring variance"
does: "Bound a projected measurement norm by the original one using leakage only along Hermitian observables."
use_when: "A positive joint state is projected onto an isometry range and a full operator norm loses too much."
kind: bound
field: "Quantum information"
status: proved
checked: "CHECKED by Codex. Rebuilt the real-vector relaxation, off-diagonal bound and scalar square."
source: "https://hexagonmath.org/2612.07277v1 § The localized capacity criterion, positive-frame compression and Hermitian variance lemmas"
found: 2026-12-28
---

## Statement

**PROVED.** In finite dimensions take an isometry \(V:A\to B\otimes E\), \(N(X)=\mathrm{Tr}_E(VXV^*)\), full-rank reference state \(\tau\) on \(A\), \(\sigma=N(\tau)\) on its support. Work on this receiver support. For a finite POVM \(E_z\ne0\) there put \(p_z=\mathrm{Tr}(\sigma E_z)\),
\[
 L(X)=\sum_z E_z\,\mathrm{Tr}(E_z X)/p_z,\qquad F(X)=\langle X,LX\rangle_{HS}.
\]
Suppose \(v\ge0\) bounds \(\|(1-VV^*)(L(Y)\otimes I)V\|^2/F(Y)\) for all Hermitian \(Y\) of nonzero frame norm (operator norm in the numerator). For \(0<\alpha<1\) set \(\eta=2\alpha-\alpha^2-2\alpha^2v/(1-\alpha)\). Require \(0\le\eta\le1\). For any \(\omega\ge0\) on \(B\otimes E\), let \(A_0=V^*\omega V,\ t=\mathrm{Tr}A_0\). Then
\[
 (1-\eta)t^2+\eta F(N(A_0))\le F(\mathrm{Tr}_E\omega).
\]

## Why it works

**CHECKED.** Use a Hermitian orthonormal basis \(H_i\). Form \(C_i=(1-VV^*)(L^{1/2}(H_i)\otimes I)V\) and block Gram matrix \(M_{ij}=C_i^* C_j\). Take \(v=\lambda_{\max}((M+M^{\Gamma_1})/2)\), where the transpose swaps the block indices. Indeed \(L^{1/2}Y\) has real coefficients of squared norm \(F(Y)\). Their rank-one projector is transpose fixed, so symmetrization preserves every needed product expectation. A tighter upper bound maximizes \(\mathrm{Tr}(MX)\) over positive trace-one \(X=X^{\Gamma_1}\).

Normalize \(\omega\) to trace one. Write \(Y=N(A_0)-t\sigma,\ u=F(Y),\ b=t(1-t)\). In the two projection blocks, \(\alpha L(Y)\ge-\alpha tI\) and the off-diagonal trace norm of \(\omega\) is at most \(\sqrt b\) by factoring through \(\sqrt\omega\). Use \(F(X)\ge2\Re\langle X,LZ\rangle-F(Z)\) at \(Z=t\sigma+\alpha Y\). This gives \(t^2+(2\alpha-\alpha^2)u+2(1-\alpha)b-4\alpha\sqrt{uvb}\). Completing the square gives \(t^2+\eta u\) since \(L\sigma=I\).

## Limits

The square root acts on Hilbert–Schmidt space. Symmetrization need not preserve positivity of the matrix. A blind POVM gives a vacuous bound. **CITED** the paper separately uses tensorization and entropy comparison. No channel-specific capacity certificates replayed.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, open diagnostic.** At a gauge-invariant cut, put retained intertwiners in the range of \(V\) and test a frame of plaquette observables. First check whether a nonconstant neutral direction has zero frame norm. If so, the bound alone misses that mode. Compare the symmetrized Gram bound with U(1) and require cutoff-independent control on a sufficient frame. No Wilson isometry or trace estimate established.

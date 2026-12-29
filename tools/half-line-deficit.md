---
name: Two half-line maps for a noncommutative trace deficit
does: Expresses a nonlinear trace difference as two positive integrals and detects failure of commutation.
use_when: Integrating out one Fourier variable produces a matrix resolvent of a shifted square plus a potential.
kind: rigidity
field: Matrix Schrödinger operators
status: proved
checked: CHECKED by Codex for the jump factor, commutator sign, Mellin weight, square and a bounded spectral window. Full equality compactness not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equality-cases-in-the-sharp-one-dimensional-matrix-Lieb-Thirring-inequality-October-5-2026/sharp-one-dimensional-lieb-thirring-inequalities-matrix-potentials.pdf Appendix A and §3, coercivity | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-one-dimensional-Lieb-Thirring-inequalities-for-matrix-potentials-October-5-2026/sharp-matrix-lieb-thirring.pdf §3, integrated trace comparison
found: 2026-12-28
---

## Statement

PROVED. Let \(B,V\) be finite Hermitian matrices, \(X_s=(sI-B)^2+V\ge bI\) for every real \(s\) with a common \(b>0\). For \(0<\sigma<1\) set \(r=1/\sigma,\ q=1+r,\ \beta=\sigma-1/2\). Use \(d\mu=c t^\beta dt\) on \(t>0\), normalized by \(\int(t^{-1/2}-(t+1)^{-1/2})d\mu=1\). Define
\[
 R=\pi^{-1}\int_\mathbb R(X_s+tI)^{-1}ds,\quad L=R^{-1},
 \quad N=\int(t^{-1/2}I-R)d\mu.
\]
If \(N\ge0\), let \(Z=Z^*\) solve \(LZ+ZL=-i[B,L]\) at each \(t\). Then
\[
 \Delta=\operatorname{tr}(NV-N^q)=\int\left\{\operatorname{tr}(ZRZ)
 +q\|R^{1/2}(L-(tI+N^r)^{1/2})\|_{HS}^2\right\}d\mu .
\]
Thus equality forces \([B,V]=0,\ V=N^r\), and commuting inputs attain equality.

## Why it works

Solve \((-(\partial-iB)^2+V+tI)\psi=0\) on each half-line with common boundary value \(v\) and finite \(H^1\) norm. The symbol is coercive on zero-trace extensions. Translation gives constant covariant derivative maps \(-S,T\) on right and left. The jump gives \(R(S+T)=2I\), so \(L=(S+T)/2,\ Z=(S-T)/2\). Adding the Riccati equations gives \(V+tI=L^2+Z^2+i[B,Z]\). CHECKED. Multiplying the Sylvester equation on both sides by \(R\) gives \(i[R,B]=-ZR-RZ\), hence \(\operatorname{tr}R(V+tI)=\operatorname{tr}(L-RZ^2)\).

Put \(P=t^{-1/2}I-R,\ F=\operatorname{tr}(V/\sqrt t-2L+2\sqrt t I)\) and \(G=\operatorname{tr}(L-2\sqrt t I+tR)\). The factorization of \(X_s+tI\) by \(sI-B-iS\) and its adjoint evaluates the integrated log determinant ratio against \(V=0\) as \(2\pi\operatorname{tr}(L-\sqrt t I)\). The roots have positive imaginary parts by decay on the right. Differentiating gives \(tF'=-F/2-G\). Both \(F,G\ge0\) and \(F+G+\operatorname{tr}ZRZ=\operatorname{tr}PV\). Since \(P=O(t^{-1/2})\) at zero and \(O(t^{-3/2})\) at infinity, integration by parts gives \(\int Gd\mu=\sigma\int Fd\mu\).

For \(D=N^r\), the square without \(q\) expands to \(G-\operatorname{tr}(PD)+\operatorname{tr}(D/\sqrt t-2\sqrt{tI+D}+2\sqrt t I)\). The last term integrates to \(\operatorname{tr}D^{1+\sigma}/(1+\sigma)\) by scalar scaling. This gives the formula without moving \(D\) through \(R\).

## Limits

Positivity of the pencil does not license taking powers of an indefinite \(N\). CHECKED. If \(\|B\|,\|V\|,\|N\|\le K\), on \(1\le t\le2\) restriction to \(|s|\le1\) gives a dimension-free lower bound for \(R\). At one common \(t\), both \(Z\) and \(L-\sqrt{tI+N^r}\) have operator norm \(O_{\sigma,K}(\sqrt\Delta)\). The two matrix equations then bound \(\|[B,V]\|+\|V-N^r\|\) by the same order for \(\Delta\le1\). No uniformity in unbounded \(K\) follows. This is an unnormalized trace.

## Tried on

- SU(2) Yang–Mills (2026-12-28) — ARGUED, open. In a proposed temporal Fourier reduction look for an exact shifted square and an interacting transverse \(V\). Compare the commutator term on noncommuting backgrounds with the commuting case where it vanishes. Reject if the reduction uses only the quadratic approximation, \(K\) grows in physical units, or the commutator controls no low modes. A positive remainder alone has no pressure sign after subtracting two volumes.
- Higher-dimensional Lieb–Thirring conjecture — ARGUED, untested. Slice in one coordinate and first check whether the transverse truncations allow the same bounds and exponent after lifting.

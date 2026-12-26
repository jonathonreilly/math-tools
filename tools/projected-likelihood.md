---
name: Observable likelihood cancelling a hidden simplex volume
does: Recover the singular Gram factor of a posterior replica law from an independent projected tuple.
use_when: A relative entropy estimate overpays for nearly degenerate tuples visible on both sides.
kind: comparison
field: Probability and information theory
status: proved
checked: CHECKED here by Gaussian splitting, determinant scaling and normalization conditional on the paper's equal-label identity. Its full disintegration proof was not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Posterior-replicas-and-conditional-information-in-Gaussian-regression-September-27-2026/paper.pdf §3 finite equal-label measure and posterior likelihood, §4 projected likelihood test and dyadic comparison
found: 2026-12-22
---

## Statement

PROVED · For sufficiently large \(d\) put \(k=m=2\lfloor d/16\rfloor,\ t=m+1,\ \ell=4k\). Let \(p\) be a probability on the unit sphere with Borel density bounded by finite \(L\) relative to uniform probability. With \(S\sim p\), take independent standard Gaussian matrices \(A,B\) with \(d\) columns and \(k,\ell\) rows respectively, independent of \(S\). Set \(Y=AS\). Draw \(t\) independent posterior samples \(S_i\) given \((A,Y)\), using fresh randomness independent of \(B\). Write \(U_i=BS_i\), \(D=[S_i-S_1]_{i=2}^t\), \(F=\operatorname{col}D\). Use the liminf of radius \(1/n\) label-ball mass divided by volume for the density \(p_M\) of \(M_\#p\).

Choose \(C_0\) measurably from \(BD\) with \(k\) orthonormal rows annihilating \(BD\). Let \(M=C_0B\), \(c=(2\pi)^{-km/2}\), and \(Z=\mathbb E\det(G^tG)^{-k/2}\) for a standard \(\ell\times m\) Gaussian \(G\). The observable
\[
 \Lambda=\frac cZ\det((BD)^t BD)^{-k/2}\,p_M(C_0U_1)^{-m}
\]
(set to zero on exceptional sets) has mean one if the signals are instead iid \(p\) independent of \(B\). For the replicas and total correlations of [replica loss](replica-loss.md),
\[
 K-K'\le Ckm+m\,\mathbb E\log\frac{p_M(MS_1)}{p_A(Y)}
 \le Ckm+Cm\log(2+\log L).
\]

## Why it works

PROVED · The paper first integrates equal labels with weight \(p_A(y)^t\,dy\) and only then divides by \(p_A(y)^m\). Relative to iid signals followed by Gaussian rows on \(F^\perp\), the joint posterior tuple and actual matrix thus have density \(cJ^{-k}p_A(AS_1)^{-m}\), \(J^2=\det(D^tD)\).

CHECKED · Write \(D=ET\) with orthonormal \(E\). Then \(BE=G\) given the tuple, and \(\det((BD)^tBD)=J^2\det(G^tG)\). The action on \(F^\perp\) is independent of \(G\), so \(M\) has exactly the required perpendicular row law even given \(G\). Integrating out \(G\) cancels \(Z\), leaving the normalized joint likelihood above. The last chi-square degree is \(3k+1>k\). Testing projected KL by \(\log\Lambda\) now subtracts the entire \(-k\log J\) term.

PROVED · For the remaining ratio bin the distance from \(S_1+F\). Since \(AF=0\), a shell at \(r\) maps into a ball of radius \(\|A\|r\) about \(Y\). After eliminating the tuple, averaging the local density divided by \(p_A(Y)\) costs at most one per fixed radius given \(A\). The bounded prior controls the innermost tail and Jensen takes the log of the shell count.

## Limits

The test must depend only on projected data. The density version at a shared label and the order of averaging matter. No generic assertion for correlated matrices or unbounded priors follows.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct Wilson application. A projected common fiber would require an observable second disintegration with exactly the same Jacobian singularity and finite normalization. Removing the Gaussian perpendicular split already breaks this proof. Untested.

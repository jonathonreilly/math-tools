---
name: Changing the comparison metric only on an opening
does: Bound a Dirichlet counting function by integrated transverse traces plus phase costs on the allowed junction values.
use_when: Different transverse operators are accurate in different cylinders and full-section bracketing loses the surface correction.
kind: bound
field: Spectral geometry
status: proved
checked: Codex checked the scalar Schur extremum, sign of compression and a one-channel endpoint
source: https://mathpreprints.org/CFSWV.JFFWN/v1.pdf §2, Theorem 2.1 and Proposition 2.3, pp. 4–8
found: 2026-12-26
---

## Statement

PROVED. Let bounded open \(\Omega\subset\mathbb R\times\mathbb R^m\) lie over a finite interval partitioned into intervals \(I_j\) of lengths \(l_j\). Bounded open \(S_j\) contain every section over the interior of \(I_j\). Let \(O_j\) be the section at the cut to \(I_{j+1}\). Take \(E>0\) and nonnegative real-preserving self-adjoint trace-class \(B_j\) on \(L^2(S_j)\) with
\[
 E\|v\|^2-\|\nabla v\|^2\le\|B_jv\|^2,\quad v\in H^1_0(S_j).
\]
Write \(B_j^-,B_j^+\) for the compressions of \(B_j,B_{j+1}\) to \(L^2(O_j)\) via zero extension. For positive definite real symmetric matrices let
\[
 d(A,B)=\sum_{\alpha\in\sigma(A^{-1/2}BA^{-1/2})}
 \left|\arcsin\frac{\alpha-1}{\alpha+1}\right|,\qquad
 D(A,B)=\sup_{H,\epsilon>0}d(A_H+\epsilon I,B_H+\epsilon I)
\]
where \(H\) ranges over finite-dimensional real subspaces and subscripts denote compression. Count multiplicity. Then the Dirichlet count through \(E\), including equality, satisfies
\[
 \pi N_\Omega(E)\le\sum_j l_j\operatorname{Tr} B_j+\sum_j D(B_j^-,B_j^+).
\]
Any junction can use a finite chain of bounded nonnegative real self-adjoint intermediate operators with costs summed. Empty spaces cost zero. Each step costs at most \(\pi/2\) times its difference rank.

## Why it works

PROVED. In finite dimensions propagate \(u'=p,\ p'=-A^2u\) using \(A^{-1/2}p\pm iA^{1/2}u\). Their unitary relation evolves by multiplication on both sides by \(e^{ixA}\). Half the total angle speed is \(\operatorname{Tr}A\). Crossings of one count negative directions by rescaling the interval, which makes the form strictly decreasing. The residual endpoint phase for symmetric boundary data \(K\) is the sum of \(\arg(\lambda+i)\) at generalized eigenvalues of \((K,A)\). Restricting both to the allowed space increases ordered eigenvalues, hence decreases the phase.

CHECKED. With \(K\) fixed diagonalize the two metrics by common congruence and vary one entry from 1 to \(\alpha\). The scalar Schur complement is \(r+i(b+s)\) with \(b\ge0\). Maximizing the angle change gives \(r^2=(b+1)(b+\alpha)\), hence sine at most \(|1-\alpha|/(1+\alpha)\). This uniform bound telescopes even if the endpoint data depend on the metrics. With one constant scalar channel the inequality becomes \(\pi\lfloor lA/\pi\rfloor\le lA\), including exact crossings. PROVED passage to trials by retaining their traces plus the leading \(q\) eigenvectors and shifting the metric by \(O(s_{q+1}+q^{-2})\), where \(qs_{q+1}\to0\) by summability.

## Limits

PROVED variant for a finite space of smooth compactly supported strict trials, with transverse supports compactly inside each \(S_j\) over the closed interval. Drop the transverse inequality and replace each trace by
\[
 \operatorname{Tr} B_j+\int_0^\infty n_+(E+\Delta_{D,S_j}-B_j^2-sB_j)\,ds .
\]
Here \(n_+\) counts positive form directions. A positive-part correction to the generator pays this integral. It can be infinite. I did not verify all packet and boundary estimates of §§9–10.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use for the positive Wilson transfer. Unitary crossing counts require a signed second-order spectral equation along the cut.
- Dirichlet Pólya conjecture (2026-12-26) · ARGUED open. Test variable section metrics at intermediate energy. Reject them if even the compressed phase bill exceeds the transverse trace saving.

---
name: Sharp norm test on moving Jacobi windows
does: Bound the top of a positive operator using fixed-width compressions computed separately from each of a total family of scalar moment sequences.
use_when: A global spectral bound is needed but estimates are available for one observable at a time and for all orders.
kind: decay-and-gaps
field: Spectral theory and Euclidean correlations
status: conditional
checked: Codex hand derivation with the finite pair sum, cap test, alternating sign inequality and chain constants checked in Lean 4.37.1 in work/Window.lean.
source: https://hexagonmath.org/2612.09439v2 §7 for translated localization and https://hexagonmath.org/2612.09422v1 §13 for separating a projected return. The Jacobi test is derived here.
found: 2026-12-29
---

## Statement

**CHECKED · Derived criterion.** Let A be a bounded positive self-adjoint operator on a nonzero Hilbert space. Let V be a set of unit vectors such that all their powers \(A^jv\), j≥0 and v in V, together have dense linear span. A total set of unit vectors suffices. For each v separately orthonormalize \(v,Av,A^2v,\ldots\) in order with positive leading coefficient, stopping at dependence. Write \(J_v\) for the matrix of A on that closed cyclic space in this basis, indexed from zero. Pad outside the index range by zero. For a fixed integer \(L\ge1\), let \(d_L\) be the supremum of the top eigenvalue on L consecutive indices, over **all** starts and v. Then
\[
 d_L\le\|A\|\le\frac{2d_L}{1+\cos(\pi/(L+1))}.
\]
The factor is optimal. There is no dimension, off-diagonal decay or lower bound on the spectral weight of an individual v in this constant.

For L=2 choose a common \(d<3/4\). Write \(a_n=J_{nn},\ b_n=J_{n,n+1}\). It suffices to have, throughout each sequence,
\[
 a_n\le d,\qquad b_n^2\le(d-a_n)(d-a_{n+1}).
\]
Use \(b_n=0\) at a terminal row. Then \(\|A\|\le4d/3<1\). The same test at \(d=3/4\) permits norm one. A gap in a semigroup with selectable fixed physical time is equivalent to the existence of some time passing the strict uniform test on the vacuum complement.

## Why it works

**CHECKED · Sharp localization.** The nth basis vector maps into the first n+2 basis directions. Self-adjointness makes the matrix tridiagonal. On a finite vector write the form as D+O, its diagonal and the two cross terms. Alternating the signs of its coordinates gives \(D-O\ge0\). Multiply the vector by every translate of
\[
 w_j=\sqrt{2/(L+1)}\sin(\pi j/(L+1)),\quad 1\le j\le L,
\]
zero elsewhere. Squared weights sum to one by the double-angle formula. The adjacent product sum is \(c=\cos(\pi/(L+1))\) by the two-neighbour recurrence. Summing the window estimates gives
\[
 d_L\|x\|^2\ge D+cO
 =\tfrac{1+c}{2}(D+O)+\tfrac{1-c}{2}(D-O).
\]
Density extends this within each cyclic space. The spectral projection above the claimed cap kills every v and commutes with A, so vanishes on the stated dense span and hence everywhere. No polarization across distinct moment sequences is necessary. For a positive semigroup \(A=e^{-\tau H}\) on the centred space the strict bound gives a gap at least \(-\log(4d/3)/\tau\) for \(0<d<3/4\). Conversely a positive gap on that space makes the norm less than 3/4 at a sufficiently large fixed time.

**CHECKED · Two ways to get the entries.** Write \(m_j=\langle v,A^j v\rangle\). Gram–Schmidt on monomials with Gram matrix \((m_{i+j})\) gives orthonormal polynomials \(p_i\). The entries are their forms with shifted matrix \((m_{i+j+1})\). Use the quotient by the exact null space. No inverse is needed to reject the first pair. It requires
\[
 d\begin{pmatrix}1&m_1\\m_1&m_2\end{pmatrix}
 -\begin{pmatrix}m_1&m_2\\m_2&m_3\end{pmatrix}\succeq0 .
\]
Every fixed pair n,n+1 uses at most moments through \(2n+3\).

Alternatively take the probability spectral measure \(\mu\) of v. On k copies weight \(\mu^{\otimes k}\) by \(\prod_{i<j}(t_i-t_j)^2\) and normalize whenever the mass is nonzero. Let \(M_k,V_k\) be the mean and variance of \(\sum t_i\), with \(M_0=0\). Then
\[
 a_n=M_{n+1}-M_n,\qquad b_n^2=V_{n+1}.
\]
Indeed the normalized alternating determinant of \(p_0,\ldots,p_{k-1}\) divided by \(\sqrt{k!}\) has this law as its squared modulus, by the leading terms and orthonormality. Acting by the sum multiplies one polynomial at a time by t. The diagonal terms give the trace of the first k rows. Repeated columns kill every cross term except replacement of the last column by \(b_{k-1}p_k\). The new normalized determinant has norm one and is orthogonal to the original. At termination the coefficient is zero. Thus the variance measures just the outward return. No log-gas assumption about the underlying physical measure is being made.

## Limits

**CHECKED · Sharp failure.** On the half-line let \(A=(2I+S+S^*)/4\) for the unilateral shift S. It is positive and contractive since \(|\langle x,Sx\rangle|\le\|x\|^2\). The initial coordinate is cyclic and gives this very Jacobi matrix. A normalized constant on n sites has form \(1-1/(2n)\), while the top of each full length-L block is \((1+\cos(\pi/(L+1)))/2\) by the sine eigenvectors. Even if V itself must be total, take \(e^{itA}e_1\) for real t, where \(e_1\) is the initial coordinate. They all have the same moments and their closed span contains all powers on \(e_1\) by finite differences at zero.

**CHECKED · Why every depth matters.** Fix any finite moment order r. Give r+1 distinct nodes in \((0,1/3)\) strictly positive weights summing to one. Solve the invertible Vandermonde system for signed weights on these nodes matching the moments through r of uniform probability on \([1/2,1]\). Subtract ε times the signed weights from the original and add ε times that uniform law. Small positive ε keeps all masses nonnegative and the moments identical. Multiplication by t now has norm one with no atom at one. Thus no finite prefix of a cyclic sequence can certify a gap without further structure. Conditioning of high Hankel matrices is a separate problem.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Open, worth testing first. Fix a nontrivial full-field phase, centre a total family of smeared field words, normalize, and use Euclidean times \(j\tau\) at fixed physical τ. A single first-pair violation at 3/4 rejects that time for this pair method. The chain gives a gapless control with mean increments 1/2 and variances 1/16. Strict slack uniform over words and orders remains to be proved. A bound for plaquette-energy words alone would leave the rest of the field space untreated.
- Moment reconstruction (2026-12-29) — CHECKED · The matched-moment example rules out certifying a gap from finite exact time data alone for a cyclic vector, even in the absence of a second invariant state.

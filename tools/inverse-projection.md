---
name: Projection localization by reversing a squared transition
does: Bound a transition through a large product projection from small-support tests and a coarser tail for the inverse map.
use_when: A polynomial is cheap on the low spectrum but huge outside it and the inverse family has the same type of estimate.
kind: multiscale
field: Quantum circuit complexity
status: proved
checked: Codex checked the squared norm, threshold exchange, coefficient scale and a finite exponent schedule by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Product-projection-localization-and-the-QAC0-parity-lower-bound-September-24-2026/paper.pdf §§2–5, especially §5 One backward step
found: 2026-12-22
---

## Statement

**PROVED.** On \(N\) qubits a count \(M\) is a sum over any subset of \(I-|v_i\rangle\langle v_i|\) on distinct sites with arbitrary unit \(v_i\). A product projection is \([M=0]\), including identity on uncounted sites. Let \(U\) consist of fixed \(d\ge0\) layers of mutually disjoint reflections \(I-2A\) about product projections, interleaved and flanked by arbitrary one-site unitaries. For fixed \(0\le s<t\) and sufficiently large \(N\) depending only on \(d,s,t\), all counts \(M,D\) satisfy
\[
 \|[M\ge N^t]U[D=0]U^\dagger[M=0]\|\le e^{-N^s}.
\]

**CHECKED** reusable step. For nonnegative self-adjoint \(C\) in finite dimension, \(Q=[C=0]\), orthogonal projections \(H,P\), and \(p(0)=1\), \(|p|\le\delta\) on the positive spectrum below \(B>0\),
\[
 \|HQP\|^2\le\|Hp(C)P\|+\delta+
 (1+\|p(C)\|)\|[C\ge B]PQ\|.
\]

## Why it works

**CHECKED.** Expand \(HQPQH\), replacing only its first \(Q\). The error then acts on \(PQ\). For \(C=UDU^\dagger,\ P=[M=0]\) the high term conjugates to \([D\ge B]U^\dagger[M=0]U[D=0]\), exactly the reversed question.

**PROVED** closure. Start at depth zero. On overlapping sites a mismatch probability \(p_i\) carries squared amplitude \(1-p_i\), so the generating function at 2 costs \(\prod(1-p_i)(1+p_i)\le1\). At positive depth a test on \(k\) sites touches at most \(k\) first-layer reflections. Expanding on both sides costs \(9^k\) and leaves three ordered tests at smaller depth. Insert two increasing mismatch cutoffs. Low sectors split into at most \((1+N)^{\lceil N^\alpha\rceil+1}\) patterns below \(N^\alpha\), each a zero test in a changed basis. Strictly larger precision exponents absorb that count.

Take \(t<b<2t-s,\ s<a<2t-b,\ (a+b)/2<u<w<t\). For \(r=\lceil N^a\rceil,\ m=\lceil N^b\rceil,\ l=\lceil2\sqrt{mr}\log m\rceil\), multiply \(\prod_{j=1}^r(1-x/j)\) by \(T_l((m+r-2x)/(m-r))\) normalized at zero, with \(T_l\) Chebyshev. The denominator exceeds \(m^{4r}/2\). Degree and log of \(\sum|c_k|N^k\) are below \(N^u\) by the recurrence, since \(O((r+l)\log N)=o(N^u)\). Monomials in \(D^k\) use at most \(k\) sites. Thus the squared bound costs \(e^{N^u-N^w}+e^{-N^a}+(1+e^{N^u})e^{-N^t}\) given the reversed estimate at \((t,b)\). To reach a vacuous scale choose successive exponent increments strictly decreasing but above \((t-s)/2\).

## Limits

**CHECKED.** An increment sequence \((t-s)(1/2+2^{-j-1})\), \(j=0,1,\ldots\), begins at \(t-s\) and crosses exponent one in finitely many steps. The polynomial roots require integer levels. The scale argument needs estimates uniform in reference bases and inverse closure. It does not give a depth-uniform bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as a projection test.** Try a count of violated representation cutoffs on a finite set of links and the projection imposing a second set of constraints. Compute the reversed high-spin block before fitting a polynomial. A large reversed tail or loss of unitarity under blocking kills this route. A bound shared by the abelian theory would be auxiliary only.
- **ARGUED · Quantum circuit depth lower bounds (2026-12-22), untested.** To allow growing depth, track the vanishing exponent slack in the three-factor step.

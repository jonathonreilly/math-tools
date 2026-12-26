# An exact finite gauge test of the pairing response

**CHECKED.** I tested the [hidden pairing](../../../work/2026-12-26/b08/response.md) on a two-dimensional periodic lattice with three spatial links, \(D=18\) time steps and \(\beta=4\log 2\). This is one doubling direction in a finite model. There is no continuum claim. The price is the same \(L^2\le 1/3002\) allocated per rectangle in the four-dimensional question.

| Group | \(1-R\) | Lower bound on \(L^2\) | Upper bound on \(L^2\) | Allocation |
|---|---:|---:|---:|---|
| Quaternion \(Q_8\) | \([47410,47411]\) | 23705 | 1648335 | passes |
| Cyclic \(C_4\) | \([4626318704,4626318705]\) | 2331819174 | 11223518080 | fails |
| Elementary abelian \(C_2^3\) | \([189148,189149]\) | 94574 | 6585845 | passes |

All three numerical columns are in units of \(10^{-12}\), rounded outwards. The upper bounds cover the **whole** parameter interval. The lower bound already rejects the cyclic example. Both groups of order eight pass. This rules out attributing the first two verdicts to noncommutativity alone.

## Local weights and the interpolation

For \(Q_8=\{\pm1,\pm i,\pm j,\pm k\}\) and its subgroup \(C_4=\{\pm1,\pm i\}\) use unit quaternions and the Wilson normalized trace. Write \(s=-1\). For the third group use a distinguished nonidentity element \(s\) and the direct sum of its four real characters taking value \(-1\) on \(s\), divided by four when taking the trace. In all examples the normalized character \(w(g)\) is \(1,-1,0\) according as \(g=1,g=s\), or neither. The third representation is a control with the same local table as the first. It is not an embedding of \(C_2^3\) into SU(2).

In the notation of the [Wilson cut](../../../work/2026-12-26/b08/response.md), take a time step's transported lower links \(a\) and upper links \(b\). Write \(a\cdot b=w(ab^{-1})\). Include the same constant on every plaquette, so a straight weight is \(2^{4+4a\cdot b}\). Extra constant factors cancel. On the middle step of a nine-step half path use paired edge weight
\[
 2^{8+4H}x^{4+J-H},\quad
 H=a_1\cdot b_1+a_2\cdot b_2,\quad J=a_1\cdot b_2+a_2\cdot b_1,\quad
 x=2^{4t}\in[1,4].
\]
The common \(x^4\) only shifts the exponents. The other four steps on either side are ordinary. Single and paired cut weights all have nonnegative polynomial coefficients.

## Why the enumeration is exact

**CHECKED by hand and in integer code.** A slice of a cycle, modulo vertex gauges, is classified by the conjugacy class of its ordered holonomy. Indeed gauge its first two edges to identity. A remaining simultaneous gauge conjugates the third. There are \(|G|^2 |C|\) equally likely spatial configurations of class \(C\) under the uniform reference. A uniform temporal gauge thus produces a uniform transported tuple of the same class. At the interpolated step sum over the upper orbit as well. This is justified by the adjacent ordinary step, which depends only on the classes. Keep the two replica classes separate at each end.

For one or two copies let \(F\) be the single-edge weight on \(G^r\), \(r=2,4\), respectively. Its third convolution power gives the sum over all length-three link tuples with the prescribed list of ordered holonomies. This works for noncommuting groups because multiplication is always in spatial order. Sum by the input and output classes, divide by the product of **input** class sizes, and include the output multiplicity in the matrix. Omitted powers of \(|G|\) are the same for all entries. Denote the ordinary matrix by \(M\), the paired step by \(J(x)\). The code checks \(J(1)=M\otimes M\).

For efficiency \(F\) is invariant under common left and common right translation. The convolutions are too. In \(\sum_y F_n(y)F(y^{-1}x)\) at \(x_1=1\), replace \(y\) by \(y y_1^{-1}\) componentwise. Right invariance of \(F_n\) and left invariance of \(F\) allow restricting \(y_1=1\) and multiplying by \(|G|\). This preserves all relative frames. During the three-edge convolution the sum of coefficients even across all holonomies is at most \(8^{12}2^{48}=2^{84}\). Packing degrees in base \(2^{96}\) introduces no carries. The matrices are unpacked before ordinary steps are attached.

The ordered half-path matrix is \(A J(x) A\) with \(A=M^4\otimes M^4\). For fixed end classes let \(P,N\) be the entries for the two possible orders at the right. The output multiplicities agree and cancel in the bias. The code checks equality of masses at \(x=4\) for every tuple. The endpoint probability used for averaging has numerator
\[
 (M^9)_{ac}(M^9)_{ca}(M^9)_{bd}(M^9)_{db}
\]
for initial classes \(a,b\), final classes \(c,d\), and denominator \((\operatorname{Tr} M^{18})^2\). It checks the total and the squared transformed bias identity.

Use the [coefficient test](../../../tools/tilted-pair-score.md) to bound the derivative in \(\log x\) at each endpoint tuple by \(m_z\), rounding up to a multiple of \(2^{-50}\). Because \(\log4<7/5\) by the first four exponential terms at \(7/10\), the integrated length satisfies
\[
 E_Q[b_0^2]\le L^2\le (49/25) E_Q[m_z^2].
\]
The left inequality integrates the derivative to the common zero. All verdicts use integer or rational comparisons.

## Independent spectral check

**CHECKED.** The single-plaquette weight is \(f=16+240\,1_{\{1\}}-15\,1_{\{s\}}\) as a function of the group element. On constants its convolution sum has eigenvalue \(16|G|+225\). On mean-zero class functions it acts by \(240I-15S\) with \(S\) translation by the central sign. For \(Q_8\) the sign exchanges the singleton classes and fixes the three others. The cyclic and elementary abelian groups have two and four disjoint exchanged pairs respectively. This gives the following lists, including multiplicities.

- \(Q_8\) gives \(353,255,225,225,225\).
- \(C_4\) gives \(289,255,255,225\).
- \(C_2^3\) gives \(353,255,255,255,255,225,225,225\).

To see why these suffice, absorb the central increment \(g=a^{-1}b\) at each of the three spatial edges, so \(b=a g\). Moving the increments to the right of the ordered holonomy conjugates them by fixed suffixes of the \(a\) tuple. For fixed transported tuple each retains its central law independently. Therefore one ordinary time step on class functions is the third convolution power, up to one scale factor. For a list \(\lambda_i\) the predicted ratio is exactly
\[
 R=\sum_i\lambda_i^{108}\big/\left(\sum_i\lambda_i^{54}\right)^2.
\]
The two computations agree as fractions in all three cases.

## Files and limits

[Exact computation](../../../work/2026-12-26/b08/finite_gauge.py) via `python3 -I work/finite_gauge.py`, two subgroup results, abelian control. The control uses the same program with `--control`. [FiniteGauge.lean](../../../work/2026-12-26/b08/FiniteGauge.lean) and kernel output check the three spectral price comparisons given the integer lists, a one-sided finite coefficient comparison on natural numbers, and the implications of the rounded length bounds. They do not certify the Python arrays, the character reduction or integration. The example deliberately has a short solvable spatial circle. A growing three-dimensional spatial boundary at weak Wilson coupling is a different estimate.

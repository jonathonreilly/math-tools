---
name: A divergence lift for the skew part of a unitary commutator
does: Factors a loop of two unitary shifts so that its skew part costs one difference on each test field even when the covariant Laplacian has arbitrarily small positive eigenvalues.
use_when: A curvature commutator is followed by an inverse divergence and bounding the two separately loses the mesh scale.
kind: bound
field: Operator inequalities and lattice gauge theory
status: conditional
checked: Codex derived this extension and checked the noncommutative identities and polynomial examples in Lean. The operator estimates are by hand. The application to a field equation is conditional.
source: https://hexagonmath.org/pdf/2612.07555v1 Lemma 5.1 and (12.40)–(12.41) for the lifting question only. The unitary estimate and lattice tests are derived here.
found: 2026-12-28
---

## Statement

**CHECKED here.** This is a separate deduction prompted by [the divergence shift](shifted-divergence.md). For unitaries \(U,V\) on one finite-dimensional Hilbert space and \(a>0\) define
\[
 D u=a^{-1}((U-I)u,(V-I)u),\quad P=UVU^*V^*,\quad K=(P-P^*)/(2a^2).
\]
Use the Hilbert direct sum norm. Then
\[
 |\langle u,Kz\rangle|\le3\|Du\|\|Dz\|,\qquad
 D^*w=Kz\quad\text{has a solution with}\quad \|w\|\le3\|Dz\|.
\]
Take the minimum-norm solution. No lower bound on the nonzero singular values of \(D\) is required.

**CHECKED lattice version.** On a periodic hypercubic lattice take two forward shifts on complex traceless two-by-two matrix fields, including conjugation by the outgoing SU(2) link at each step. Use the normalized sum of Hilbert–Schmidt inner products. Their loop \(P\) acts by conjugation by the plaquette matrix \(p(x)\). For the anti-Hermitian curvature \(F=(p-p^*)/(2a^2)\) and scalar \(\rho(x)=1-\operatorname{tr}p(x)/2\),
\[
 Kz=(1-\rho)[F,z],\qquad
 \min_{D^*w=[F,z]}\|w\|\le
 3\|Dz\|+\frac{2\sqrt2}{a}\|\rho z\|.
\]
In particular \(\|\rho\|_\infty\le C a\) gives a uniform inhomogeneous first-order bound for this choice of \(F\). For \(K\) no plaquette condition is needed. With extra directions one can extend the solution by zero in those directions.

## Why it works

**CHECKED.** Put \(X=U^*,Y=V^*\). The identity doing the work is
\[
 P-P^*=(UV-I)(XY-I)-(VU-I)(YX-I)
 +[U-I,V-I]+[X-I,Y-I].
\]
Every factor \(UV-I\), in either order or with both adjoints, applied to \(z\) has norm at most \(\sqrt2 a\|Dz\|\), by telescoping and unitarity. Move the first factor of each product to the other side of the inner product. The first two terms together cost \(4a^2\|Du\|\|Dz\|\). Each bracket costs \(a^2\|Du\|\|Dz\|\) by two-coordinate Cauchy–Schwarz. Divide by \(2a^2\). The functional on \({\rm ran}\,D\) given by \(Du\mapsto\langle u,Kz\rangle\) is well-defined and bounded. Its representing vector in that range is the desired solution.

For SU(2), \(p^*=(\operatorname{tr}p)I-p\). Expanding \(pzp^*-p^*zp\) gives \((\operatorname{tr}p)[p,z]\), and \(a^2[F,z]=[p,z]\). To control the missing term move the bracket inside the trace onto \(u^*\). Pointwise \(\|[u^*,p]\|_{\rm HS}=\|(P-I)u\|_{\rm HS}\). The four-step telescoping bound is \(\|(P-I)u\|\le2\sqrt2 a\|Du\|\). Pair against \(\rho z\) and use the same representation argument. The two algebra identities and the squared scalar inequalities are in [Transport.lean](../work/2026-12-25/b33/Transport.lean).

## Limits

**CHECKED counterexamples.** Let the physical side be \(L\), the number of sites per side \(D_0\) even, \(a=L/D_0\), \(n=D_0^2\) and \(c+is=(n+i)/\sqrt{n^2+1}=e^{i\theta}\). Write \(E\) for the constant upper triangular matrix unit, of norm one. Using complexified fields suffices since any bound on the real adjoint space extends by taking real and imaginary parts in an orthonormal real basis.

1. **Flat links.** Take direction 1 links \({\rm diag}(e^{i\theta},e^{-i\theta})\) and other links identity. The constant \(E\) is an eigenvector of \(D^*D\) of eigenvalue \(4s^2/a^2>0\). Even off the kernel, solving \(D^*w=E\) costs at least \(a/(2s)\ge LD_0/2\) by testing against \(E\). Equivalently the spatial mean \(x+iy\) of the first root component satisfies \((-2-2ni)(x+iy)=a(n^2+1)\), so \(2y=LD_0\). See [Flat.lean](../work/2026-12-25/b33/Flat.lean).
2. **Bounded curvature.** In a fresh configuration set direction 1 links to identity, direction 2 links to \({\rm diag}(e^{i\sigma\theta},e^{-i\sigma\theta})\) with \(\sigma=(-1)^{x_1}\) for integer site index \(x_1\). Other links are identity. The plaquette angle is \(-2\sigma\theta\), so \(\|F(x)\|_{\rm op}=2cs/a^2\le2/L^2\). The links are constant along direction 2 and \(D^*D E=4s^2 E/a^2\). With \(z=i\sigma E\), \([F,z]=(4cs/a^2)E\). Testing against \(E\) forces \(\|w\|\ge2c/a\) for any solution. This rules out a uniform bound by \(\|z\|\) alone. Here \(\|Dz\|\ge2/a\). See [Alternating.lean](../work/2026-12-25/b33/Alternating.lean).
3. **Center signs.** For \(4\mid D_0\), multiply the direction 2 links of example 2 by central signs \(b_j I\), \(j=x_1,\ b_0=1,\ b_{j+1}=(-1)^j b_j\). Their pattern has period four. This preserves both adjoint shifts but multiplies \(p\) and \(F\) by \(\sigma\). Now the constant \(z=iE\) produces the same source and the same loss while \(\|Dz\|=2s/a\to0\) at fixed \(L\). Half the plaquettes approach \(-I\). Thus even the inhomogeneous first-order estimate for the unweighted bracket needs some further restriction. This final sign change is checked by hand.

The Lean files certify the indicated polynomial reductions, not the lattice model, analytic bounds or the Wilson measure. No optimality claim for the constant 3.

## Tried on

- **Yang–Mills, 2026-12-28. CHECKED at the deterministic operator level.** Unrestricted inverse estimates fail even after removal of stabilizers. The estimate for \(K\) works on every configuration. **ARGUED · open.** Derive the precise commutator in a constrained response and check whether it occurs as \(K\), or with a controlled remainder, on a source with one paid derivative. Example 2 kills a source estimate based only on its norm. Example 3 kills a free replacement of \(K\) by the unweighted bracket. In the abelian adjoint representation this loop vanishes. These observations supply no decay rate, measure estimate or continuum limit.
- **Magnetic lattice operators. ARGUED · untested.** On general unitary bundles the first bound still applies. First test whether the observable is the skew loop itself. The SU(2) trace calculation need not extend to higher rank.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Obtained a weighted inverse estimate and a local divergence lift at the sampled connection. Outcome: PROVED (253)–(254). Four transverse coordinates control the singular set. This inverse acts on adjoint color, and a scalar can survive the contraction. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).

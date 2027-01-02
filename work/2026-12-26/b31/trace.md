# From a block estimate to the excited trace

**CHECKED, conditional deduction in this batch.** The [lattice Hamiltonian paper, §§2.2–2.4](https://doi.org/10.5281/zenodo.25643468) uses a weighted norm to exclude low eigenvalues. Here the same two input bounds also control a sum over eigenvalues. This uses [rotation of closed block paths](../../../tools/cyclic-columns.md). The calculation keeps the Fourier multiplicities visible. It does not identify the continuous-time Hamiltonian with the Euclidean Wilson transfer operator.

## Heat profile

**CHECKED.** Work modulo constants in the setting of [shared return](../../../tools/shared-return.md), with electric labels $d_i=E$ on $P$ and $d_i\ge3E/2$ on $Q$. Assume the two input inequalities there and $0\le\eta<\epsilon<1$. Put $\alpha=3\epsilon/(1+2\delta)$ with $(\delta-\eta)(1+2\delta)=3\epsilon(\epsilon-\eta)$ and $\eta<\delta<\epsilon$. Use weights one on $P$ and $\alpha$ on $Q$. A single low input has weighted drift cost at most $(\eta+\alpha(\epsilon-\eta))d_i=\delta d_i$ relative to its input norm. A high input costs at most $\epsilon d_i/\alpha=(1+2\delta)d_i/3$. Consequently for $H=D+V$ the excited heat trace satisfies
$$
|\operatorname{Tr}_{\rm exc}e^{-tH}|
\le m_P e^{-(1-\delta)tE}
+\sum_{i\in Q}m_i\exp[-2(1-\delta)t d_i/3] .
$$
This holds for every finite compression retaining whole blocks. The argument below gives sufficient conditions for the infinite-dimensional statement. Optimizing for a particular $t$ may favor another $\alpha\in(\epsilon,1]$. The two rates before substitution are $(1-\eta-\alpha(\epsilon-\eta))E$ and $(1-\epsilon/\alpha)d_i$.

**CHECKED · A sharp exponent.** Take $D=\mathrm{diag}(1,3/2)$ and $V$ with zero diagonal and upper and lower entries $-3/10,-1/5$. In the sum norm the two inputs hold with $\epsilon=1/5,\eta=0$. The positive root is $\delta=1/10$, giving $\alpha=1/2$. The bound is $2e^{-9t/10}$. The characteristic polynomial factors as $(z-9/10)(z-8/5)$, so the slow exponent cannot in general be increased.

## Passage to infinitely many blocks

**CHECKED with explicit hypotheses.** Let $P_j$ now denote increasing finite block truncations exhausting all blocks. Assume the exact heat evolution $u(s)$ of each finite-support datum is a classical solution with values continuous in the graph norm $\|v\|+\|Dv\|$ on $[0,t]$ in the weighted sum space, with the same column bounds there. Suppose the exact heat operator is trace class on a Hilbert realization with the same diagonal traces and the trace given by the block sum. The latter holds, for instance, for mutually orthogonal blocks or after a bounded invertible similarity to that situation.

For $H_j=P_j H P_j$ on its finite range, the small Euler steps are contractions in the weighted sum norm by the positive rates above. Thus $\|e^{-sH_j}\|\le1$. The equation for $P_j u$ has the additional forcing $-P_jV(1-P_j)u$. Duhamel bounds the difference from the compressed evolution at $t$ by
$$
\int_0^t\|P_j V(1-P_j)u(s)\|\,ds
\le \int_0^t\|D(1-P_j)u(s)\|\,ds\longrightarrow0 .
$$
Graph continuity gives uniform tails by compactness of the time interval. Hence every fixed block converges on a basis. Fatou for the **absolute diagonal block traces** yields the stated bound. Bounds on signed totals alone would not justify this passage.

**ARGUED / CITED inputs for the finite spatial group product.** For a positive smooth ground state on a fixed compact product, the weighted and Haar $L^2$ norms are equivalent, also after quotienting constants. The source uses the ground-state change of function and the Peter–Weyl decomposition. With its convention $f_i=\operatorname{tr}(A_i\rho_i)$, the trace norm of $A_i$ is at most $(\dim\rho_i)\|f_i\|_2$ by singular-value Cauchy and matrix coefficient orthogonality. The representation dimensions and counts up to electric energy $x$ grow at most polynomially in $x$ on any fixed lattice. Thus sufficiently high uniform Sobolev control and continuity imply the graph-continuity input by summing the Fourier tails. Smooth heat orbits up to time zero for smooth data and trace class in this realization are analytic premises here. No uniform comparison of ground-state densities as the lattice grows is used.

## What happens to multiplicities

**CHECKED.** For $L$ spatial links, spin labels $j_\ell\in\{0,1/2,1,\ldots\}$ and $d_i=(u/2)\sum_\ell j_\ell(j_\ell+1)$, the full coefficient block dimension is $\prod_\ell(2j_\ell+1)^2$. The physical dimension is no larger. Put $c=2(1-\delta)/3$. Enlarging to all nonconstant product representations bounds the profile by
$$
\left(1+\sum_{j=1/2,1,\dots}(2j+1)^2 e^{-ctu j(j+1)/2}\right)^L-1.
$$
For $ctu\ge1$ the sum is at most $C e^{-3ctu/8}$ by factoring out the first exponent and comparing the rest with a fixed Gaussian series. At fixed $u>0$ and $\delta<1$, $L=3N^3$ and $t$ proportional to $N$, the bound tends to zero since $(1+x)^L\le e^{Lx}$. This is a conditional Hamiltonian calculation in the regime of its drift estimates. It does not address a sequence on which the input estimates fail.

## First Wilson test

**CHECKED.** For the actual transfer on a rectangle, normalize its simple leading eigenvalue to one and work on the quotient by that eigenspace. For an even period $D$, real spectrum and finite traces, let $U$ be the sum of the remaining $D$th powers. The ratio for doubling is at least $(1+U)^{-2}$ since the numerator is at least one. The column lemma therefore suffices if $\sum_i m_i q_i^D\le1/3000$. Then $-\log A_i\le2U\le1/1500$ and the [four doublings](../../../work/2026-12-26/b31/wilson.md) cost at most $1/100$.

**ARGUED.** The first diagnostic is the low-band count. If at least $c_0D^3$ blocks with $c_0>0$ have $q_i\ge e^{-C/D}$ for fixed $C$, this proposed upper bound is itself at least $c_0D^3 e^{-C}$. Such a certificate fails even if the actual trace is small. A useful decomposition would have to combine translates into momentum or physical-scale blocks, sum their full dimensions, and prove the column inequalities after that change. Nothing here supplies a nonabelian saving in that step. A proof working identically for weak U(1) would fail the intended test.

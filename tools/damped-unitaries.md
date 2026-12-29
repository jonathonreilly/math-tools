---
name: Compressing an ordered product of independent random unitaries
does: Turn a bound on each mean matrix into cancellation between arbitrary tests of low interaction order, with a sharp transition for scalar factors.
use_when: The same random inputs enter both test functions and the ordered product, so multiplying the mean matrices loses the dependence.
kind: decay-and-gaps
field: Product spaces and operator inequalities
status: conditional
checked: CHECKED by Codex by a two-projection estimate and a matching scalar example. This is a separate derivation inspired by block truncation. The required approximation of physical rows remains open.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-mean-analytic-rank-of-quadratic-twists-of-elliptic-curves-October-6-2026/paper.pdf (§5, block degree motivation only. Conditional extension derived here in Why it works, application in ../work/yang-mills.md §2. The paper makes no matrix-product claim) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-mean-analytic-rank-of-quadratic-twists-of-elliptic-curves-October-6-2026/build/sections/model.tex#L115-L198
found: 2026-12-26
---

## Statement

**CHECKED** Conditional extension. Work on a finite product of probability spaces. Let \(U_i(x_i)\), \(1\le i\le k\), be measurable unitary matrices of the same size and \(\|\mathbb E U_i\|_{\rm op}\le\rho_i\le1\). Degrees below count *coordinates*, not powers. Write \(P_i\) for averaging coordinate \(i\), \(Q_i=I-P_i\), and \(\Pi_s\) for the orthogonal sum of \(\prod_{i\in S}Q_i\prod_{i\notin S}P_i\) over \(|S|\le s\). This includes all sums of functions of at most \(s\) coordinates. Let \(M\) multiply pointwise by \(U_1\cdots U_k\) on vector-valued \(L^2\). For integers \(s,r\ge0\) and \(0<t\le1\),
\[
 \|\Pi_s M\Pi_r\|\le
 t^{-s-r}\prod_i\sqrt{1-(1-t^2)(1-\rho_i)}
 \le t^{-s-r}\exp[-(1-t^2)L/2],\qquad L=\sum_i(1-\rho_i).
\]
Thus for \(0<h=s+r<L\), take \(t^2=h/L\) to get \(\exp[-(L-h+h\log(h/L))/2]\). At \(h=0\) one may use the exact product of the means. Conditioning on any exterior that leaves the product law intact is allowed, as are fixed unitary rotations between factors.


## Why it works

**CHECKED** For one factor write \(P=P_i,\ Q=I-P,\ S=P+tQ,\ U=M_{U_i}\). Then \(\|PUP\|\le\rho_i\). For \(g\), the squared norm of \((Pg,PUg)\) is at most \((1+\rho_i)\|g\|^2\). Indeed, the adjoint sends constant-in-\(i\) pairs \((a,b)\) to \(a+U^*b\), with cross term bounded by \(2\rho_i\|a\|\|b\|\). Hence
\[
 \|Qg\|^2+\|QUg\|^2\ge (1-\rho_i)\|g\|^2.
\]
Set \(g=S f\). The exact loss through \(SUS\) is \((1-t^2)(\|Qf\|^2+\|QUg\|^2)\). Inside the parentheses replace \(\|Qf\|^2\) by \(\|Qg\|^2+(1-t^2)\|Qf\|^2\). The last term is precisely \(\|f\|^2-\|g\|^2\). This proves the one-factor bound. The scalar slack is checked in [Budgets.lean](../work/openai/b34/Budgets.lean).

For \(D=\prod_i S_i\), operators acting on different coordinates commute with the other dampers, so \(DMD=\prod_i(S_i M_{U_i} S_i)\) in the original matrix order. Now \(\|D^{-1}\Pi_s\|\le t^{-s}\). No sum over pairs of supports is necessary.


## Limits

**CHECKED** The threshold \(s=r=L/2\) is sharp in scale and constant for general products. Let independent scalar \(u_i\) take values \(\pm1\) with mean \(\rho\in[0,1)\). Take the unit function in \(L^2\) given by \(f=\prod_i\big((1+u_i)/\sqrt{2(1+\rho)}\big)\), with the normalization inside each factor. Then \(Mf=f\). The squared degree distribution is exactly binomial with parameter \((1-\rho)/2\), by expanding each factor into its mean and centered part. For \(s/k>(1-\rho)/2\) by a fixed margin, \(\|\Pi_s f-f\|_2\to0\) by the variance bound. Thus \(\|\Pi_s M\Pi_s\|\to1\). At equality this argument gives no conclusion.

For an arbitrary unit vector \(f\), the additional error in the quadratic form after truncation is at most \(2\|(I-\Pi_s)f\|\). Controlling this tail can be harder than the compression.


## Tried on

- **CHECKED** Yang–Mills (2026-12-26), works on selected Wilson links for an adjoint loop and a commutator of two loops. See [the proof and the high-degree test](../work/openai/b34/yang-mills.md#2-two-loops). **ARGUED** Test the interaction-order tail of an actual invariant transfer row first. An unsuppressed scalar channel can defeat the gap even with excellent cancellation in every adjoint term. **CHECKED** A [sparse test over all seams](sparse-mixture-test.md) rules out accurate approximation of the raw reconnection difference by polynomially many bounded terms of this kind, even when the cut position is averaged.
- **CHECKED** On unbiased signs, \(\rho=0\) and the first bound is \(t^{k-s-r}\). Sending \(t\) to zero gives exact annihilation when \(s+r<k\), as multiplication by parity complements Fourier supports.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Used anticorrelated amplitudes on a common erased set, with both first moments and the product moment equal to one. Outcome: PROVED (222)–(225). Both squared costs are controlled by the separated derivative estimate. Independent erasures need not leave the same links free in the two inputs. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).

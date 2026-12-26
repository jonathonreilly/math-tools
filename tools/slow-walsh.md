---
name: Turning slow Walsh decay into dimension growth
does: Remove a rank-dependent prefactor in Walsh decay using a fixed-length moment test and a growth implication for the same operator.
use_when: A bad pairing can be lifted equivariantly and two independent copies can be extracted from a single Fourier coefficient.
kind: decay-and-gaps
field: Banach space theory
status: proved
checked: Codex checked the phase cancellation, frame tags, binary rank substitution and iteration by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-cotype-cotype-conjecture-under-the-approximation-property-September-23-2026/paper.pdf §§2–4
found: 2026-12-22
---

## Statement

**PROVED.** Use real Banach spaces. Write \(c_m(Y)\) for the least constant such that
\[
 (\sum_{i=1}^m\|y_i\|^2)^{1/2}\le c_m(Y)(\mathbb E\|\sum_i\epsilon_i y_i\|^2)^{1/2}
\]
for independent uniform signs. Assume \(c_m(G^*)\le D_g,\ c_m(F)\le D_f\), with \(D_g,D_f\ge1\). Put \(a=1/(48D_g\sqrt m), b=1/(48D_f\sqrt m),\ d=\lceil2\log_2 m\rceil\). Require \(4\le d<m,\ m\min(a,b)\ge80d(d+1)^2\). For bounded \(T:G\to F\), let \(w_n\) be the probability \(L^2(G)\to L^2(F)\) norm of \(x\mapsto(\mathbb E_u(-1)^{u\cdot v}Tx_u)_v\) on \(\mathbb F_2^n\).

There is \(0<c\le1/2\) depending only on \(m,D_g,D_f\) such that for \(n>4m\)
\[
 w_{n-2m}\le2 w_n\quad\Longrightarrow\quad w_{2(n-2m)}\ge c w_n .
\]
For finite rank \(T\), or an operator-norm limit of such maps with the same domain and range, \(w_n\le w_{n-2m}/2\) for all \(n\ge4m(K+2)+2\), for any integer \(K>\log_2(1/c)\).

## Why it works

**PROVED** construction. Pair an input and dual test to get \(\gamma\ge w_n/2>0\) for \(T\ne0\). Make its average an exact kernel by adjoining independent uniform translations \(\alpha,\beta\) to the \(L^2\) spaces, translating the two tests by these and multiplying by signs with exponents \(u\cdot\beta+\alpha\cdot\beta,\ \alpha\cdot v\). Their pairing is now \(\gamma(-1)^{u\cdot v}\). Further average coordinates over \(H,H^{-t}\) for uniform invertible \(H\). These finite \(L^2\) enlargements preserve all \(w_j\) and the moment bounds.

For independent \(m\)-frames \(U,V\) on the two sides (independent within each), lift the vectors to unit ball families \(P_{U,\epsilon},Z_{V,\delta}\) whose first sign moments recover the vectors times \(a,b\). This uses duality for the first-moment map and \(L^2\le24 L^1\) for sign sums (§2). Average over frame stabilizers, then transport. The pairing depends only on the sign matrix \(S_{ij}=(-1)^{u_i\cdot v_j}\) and lift labels, by transitivity. Twist rows and columns by the labels, average, take the odd part and divide by \(\gamma\). The singleton versus frame versions give the margins for the [rectangle exclusion lemma](odd-rectangles.md).

**CHECKED** the dimension change. Put \(n'=n-2m\). Tags \(U_i=(u_i',e_i,0), V_j=(v_j',D_{:,j},e_j)\) keep arbitrary tuples independent. With all \(u_i'=u,\ v_j'=v\), subtracting the pairing for \(D+\mathbf1\) from that for \(D\) and halving bounds the odd part by \(w_{n'}\), hence by \(4\gamma\) under slow decrease. A rank \(k\ge2\) coefficient survives for some fixed labels with magnitude \(\ge c_*\gamma\). Average the dual test against \((-1)^{\langle P,D\rangle}\) over uniform \(D\). The remaining sign has exponent \(\sum P_{ij}u_i'\cdot v_j'\). Substitute the rows of matrices \(I,J\) with \(I^tPJ=1_k\) as linear combinations of \(k\) free vectors on each side. This gives \(w_{kn'}\ge c_*\gamma\), and monotonicity gives the claim with \(c=\min(1/2,c_*/2)\).

## Limits

**CHECKED** the reusable iteration. The \(w_j\) decrease weakly by tensoring with another normalized Walsh transform. After one slow step, \(K\) consecutive blocks of length \(2m\) starting at \(\lceil3n/2\rceil\) fit before \(2n-4m\). Their total drop factor is at most \(1/c<2^K\), so another slow step occurs there at height \(\ge c w_n\). Repetition gives heights \(\ge c^j w_n\) at indices \(\ge(3/2)^jn\), impossible against \(D_T2^{-n_j/2}\) from factoring this fixed finite-rank operator through Hilbert space. Take norm limits at fixed indices only afterwards. The argument fails if each step changes the operator with uncontrolled \(D_T\). The coefficient constant is existential. I did not audit the §2 stopping-time constant or all equivariant choices.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), failed for a direct time substitution.** On a fixed box let \(w_n=\lambda^n\) for one normalized excited eigenvalue. Whenever \(\lambda^{2m}\ge1/2\), every step is slow but \(w_{2(n-2m)}/w_n=\lambda^{n-4m}\to0\) for \(\lambda<1\). Thus proving the growth premise on unmodified time powers already excludes the slow eigenvalue. A scale profile would need an independent mechanism creating two tests without changing cutoff or volume.

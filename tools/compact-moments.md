---
name: Compact factorization preserving dual sign moments
does: Factor a finite-dimensional inclusion through a compact injection whose domain dual retains a prescribed moment estimate.
use_when: The approximation property is available without norm control and passing directly to a quotient of the dual loses cotype.
kind: construction
field: Banach space theory
status: proved
checked: Codex checked the lift correction, quotient shift and compact approximation estimates by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-cotype-cotype-conjecture-under-the-approximation-property-September-23-2026/paper.pdf §5, compact domain lemma and main proof
found: 2026-12-22
---

## Statement

**PROVED.** Fix \(m\ge1,\ \Delta\ge1\), a real Banach space \(X\) and a nonzero finite-dimensional \(E\subset X\). Assume for all \(x_i^*\in X^*\)
\[
 (\sum_{i=1}^m\|x_i^*\|^2)^{1/2}
 \le\Delta(\mathbb E_\epsilon\|\sum_{i=1}^m\epsilon_i x_i^*\|^2)^{1/2}
\]
with independent uniform signs. Then the inclusion \(E\hookrightarrow X\) factors as \(J\iota\) through a Banach space \(G\), where \(\|\iota:E\to G\|\le1\) and \(J:G\to X\) is compact and injective with \(\|J\|\le2\). The same inequality holds on \(G^*\) with \(12\Delta\). If \(X\) has the ordinary approximation property, \(J\) is an operator-norm limit of finite-rank maps.

## Why it works

**CHECKED** by hand. Build \(E=E_0\subset E_1\subset\cdots\) finite-dimensional. The map from sign-indexed \(L^2(X)\) to tuples taking first moments is onto via the sign sum. Its adjoint is bounded below by \(1/\Delta\), so unit tuples lift with norm \(<2\Delta\) by quotient duality. Adjoin to \(E_{\ell+1}\) values of such lifts for a finite net of unit tuples of \(E_\ell\) of mesh \(\le\min(1/2,\Delta/\sqrt m)\). Repair each residual by its sign sum, costing at most \(\sqrt m\) times mesh. Thus all tuples at level \(\ell\) lift one level up with factor \(3\Delta\).

On the Hilbertian direct sum of these Banach spaces define \(j(z)=\sum2^{-\ell}z_\ell\). Cauchy–Schwarz gives norm \(\le\sqrt{4/3}\) and uniform vanishing of tails. Quotient by \(\ker j\) via \(Q\) and let \(JQ=j\). Twice the forward shift \(R\) has \(jR=j\), hence \(QR=Q\). For each input in \(G\) take a representative costing at most twice its norm. Lift levelwise, double, and shift forward. Squaring and summing costs at most \(2\cdot3\Delta\cdot2\) in norm. Project by \(Q\) to recover the exact input moments. Pair with a dual sign sum to finish.

## Limits

The truncations of \(j\) need not descend. Instead use approximation on the compact closure of \(J(B_G)\), so \(\|S_jJ-J\|\to0\) without a common bound on \(\|S_j\|\). The construction is for one tuple length at a time. **PROVED** in the paper, combined with [Walsh decay](slow-walsh.md), this bounds the Walsh norms on each finite input to the identity. Uniform copies of \(\ell_1^{2^n}\) would prevent decay by testing their basis vectors. The equivalence with failure of K-convexity is **CITED** from Maurey–Pisier and Pisier, not rechecked here.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no direct use.** A finite list of field words could be factored this way, but nothing preserves the transfer form or yields a uniform trace estimate. Hilbert space already has the moment bound with constant one.
- **CHECKED — attempting to build a basis (2026-12-22), failed for direct truncation.** For \(0\ne e\in E\), the tuple \((e,-2e,0,\ldots)\) lies in the kernel of \(j\), but its truncation to the initial slot does not. This blocks the proposed successive projections.

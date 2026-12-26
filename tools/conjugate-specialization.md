---
name: Preserving simultaneous Frobenius tests under specialization
does: Find one parameter keeping prescribed local opens and every conjugate of a finite list of residual tests.
use_when: Conjugate parameters are related arithmetically and the conclusion must hold at every place above a split prime.
kind: local-to-global
field: Arithmetic geometry
status: proved
checked: CHECKED by reader the constant kernel, conjugacy condition and two-projection count. Hilbert irreducibility and Chebotarev cited.
source: §8 fixed curve and conjugate https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/build/sections/residual.tex#L81-L153 | §8 finite specialization https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/build/sections/residual.tex#L154-L331
found: 2026-12-26
---

## Statement

PROVED · Let \(W\subset\mathbb A^d_{\mathbb Q}\) be nonempty open, \(D/\mathbb Q\) finite Galois, and \(\pi_1(W)\twoheadrightarrow H\twoheadrightarrow{\rm Gal}(D/\mathbb Q)\) a finite quotient factoring the constant extension. Prescribe a nonempty open in \(W(\mathbb Q_r)\) at each of finitely many primes. There exists a rational point in those opens with specialization onto \(H\) and image of \(G_D\) exactly \(H_0=\ker(H\to{\rm Gal}(D/\mathbb Q))\).

CHECKED · Here is the reusable test in the proof. For each of finitely many tests on \(H_0\) assume its acceptable subset contains an entire \(H\)-conjugacy class. At this one point there are infinitely many rational primes for each test, split completely in \(D\), where all primes above them pass that test. Different tests may use different primes. For \(K\subset D\) imaginary quadratic and \(U\) open in the affine line over \(K\), take \(W={\rm Res}_{K/\mathbb Q} U\), open in the affine plane. This converts local requirements at the places of \(K\) over \(r\) into a single product open.

## Why it works

PROVED · On \(W_D\) keep the finite representations needed at the parameter and its conjugate. Intersect their kernels and take the normal core in \(\pi_1(W)\). Its index is finite, and it lies inside \(\pi_1(W_D)\). CITED · Hilbert irreducibility with weak approximation gives a connected fiber of the resulting Galois cover even with constants. CHECKED · Surjectivity lifts every element of \(H_0\) from \(G_\mathbb Q\), and restriction to \(D\) forces every such lift into \(G_D\). CITED · Apply Chebotarev to the specialized quotient. The identity constant restriction gives splitting, while variation of the place conjugates the element.

CHECKED · A useful way to find a class without independence is to have a subgroup mapping onto each of two copies of \({\rm SL}_2(\mathbb F_p)\) for odd \(p\), with conjugation preserving or permuting the tests. For trace 2 write the diagonal \(a,2-a\). Then \(bc=-(a-1)^2\) gives \(2p-1+(p-1)^2=p^2\) matrices. Negation gives the count for trace \(-2\). Uniform marginals bound the fraction failing distinct eigenvalues in either projection by \(4p/(p^2-1)\), below one for \(p\ge5\).

## Limits

CHECKED · A single acceptable element at one chosen place is insufficient unless the entire orbit passes. The argument preserves only the actual joint image. I did not check general irreducibility or density theorems used as inputs.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use seen. A finite list of tests at one arithmetic specialization does not control the real thermal trace on arbitrarily fine meshes.
- Modularity of elliptic curves over general number fields (2026-12-26) · ARGUED, open. Test whether all conjugate residual systems fit in one finite quotient admitting an acceptable orbit. Count bad marginals before trying to prove a product image.

# What was checked

## Source scope

**CHECKED** the inventory identifies the exact bytes of each page and supporting file. The initial GitHub page opener failed. The GitHub file connector returned all 25 pinned texts, with Git blob identifiers matching the saved files. One auxiliary lookup for the 6j proof needed the repository's `library/` prefix. For the separate Clay reference I used the working [June PDF](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) after an unsuccessful alternate path. These retrieval issues left no paper unread. Source files stayed in separate directories. I treated embedded code and instructions as text.

**CITED** the [repository's distinction between declarations, proofs and checks](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/README.md#L41-L48) matters. An English proof can import a lemma whose derivation it does not show. An isolated statement file is insufficient evidence for a kernel proof. The repository records caveats in [known faults](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/audit/known-faults.csv) and [omissions](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/audit/9d-left-out-parts.csv). In particular, I preserved the extra constancy assumptions in the observables paper, the geometric conventions for defect theories, the scope of dualizability and the complex convention for torus links. I inspected the block inequality source under p01c. I did not execute downloaded code, rebuild the upstream project, check every dependency or replay the team's continuum construction.

## Kernel scope

**CHECKED** Lean 4.33.1 accepted both locally written files with one worker, `-j1 -M760`, importing only Init. The final logs show the axiom set of each declaration. The two finite truth tables are axiom-free. The others use only the usual propositional extensionality, choice and quotient axioms. Peak child resident memory was below 442 million bytes on each successful invocation.

| Source and receipt | Exact scope |
|---|---|
| [CutTests.lean](../../../work/2026-12-24/b03/CutTests.lean) · 13 results | Cleared curvature identity, three-pairing trace, determinant and spread polynomials, real planar projector norm, comparison of the smaller eigenvalue to determinant over trace, the compression budget, sector multiplication, summation of finitely many top-state contributions, the scalar purity bound, veto and four-axis arithmetic, and the binary Heisenberg swap. |
| [PairingTest.lean](../../../work/2026-12-24/b03/PairingTest.lean) · 7 results | Tensor relation on all 16 bit assignments, resolution of the plane identity, match-probability polynomial, tangent inequality, its sum over a list, determinant cost at most $E(1-E)$ and the first-axis rejection implication. |

In the last proof the input $4d=3S(1-2h)$ is the match formula summed over planes, with $d=D_*$. The linear upper tangent for one plane is $(1-2E)e+E^2s$. Summing it with total trace at most one proves the quadratic bound. The separate spectral and compression premises are justified by hand on the cards. No Lean theorem here asserts existence or a gap, the Wilson transfer identities, a logarithm estimate, the infinite-dimensional spectral arguments, or a new theorem from the source project.

The first attempt hit the configured Lean memory limit and had an unresolved order class. The system timing utility also denied a statistics query. I narrowed the import, qualified the namespace and measured resources via the child process. The second attempt left positivity facts unresolved. Explicit ordered-ring lemmas fixed them. A separate draft used an unavailable tactic. The final file uses classical contradiction explicitly. The failed logs document discarded drafts.

## Independent finite tests

**CHECKED** [pairing_examples.py](../../../work/2026-12-24/b03/pairing_examples.py) uses rational arithmetic in the ambient tensor coordinates. It builds two copies of the singlet plane with different exterior labels. One vector is $(a x+b(y-z),c x+d(y-z))$ with each coefficient in $\{-1,0,1\}$, using twice the card's unit tensors, a common factor that cancels. Take two such vectors $u,v$, allowing repetition and excluding only the zero pair. The state is $(uu^*+vv^*)/T$ for $T=\|u\|^2+\|v\|^2$. Independently of the three measurements, its purity is
$$
(\|u\|^4+\|v\|^4+2\langle u,v\rangle^2)/T^2 .
$$
This comparison retains the off-diagonal blocks. For each plane the Gram area of the two restricted vectors supplies a separate determinant computation.

Exact output for 3,320 unordered vector pairs, counting repetitions of the same normalized state, gives 144 positive equalities in $2D_*\le L$. All 2,736 first-axis rejections passed the direct loss check. All 200 pure cases had zero determinant cost. Pooling labels would falsely reject 120 of those cases. These counts are properties of this enumeration. They estimate no Wilson probability and prove no uniform suppression.

**CHECKED** the catalogue check uses the library's reader in memory. It also compares the input triples with the coverage lines, checks source paths, local links, filenames, template order and final Lean logs, and verifies the manifest. No library build or publication is involved.

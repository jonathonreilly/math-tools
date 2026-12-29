---
name: Coherent rank tags with separate exceptional sets
does: Encode a successor length of ranks by shorter tags accurate on each countable diagram, and obstruct one pattern valid at every arity.
use_when: Local witnesses can discard countably many columns each but global uniformity would imply a well-founded collapse.
kind: counterexample
field: Infinitary model theory
status: proved
checked: CHECKED by Codex by reconstructing the diagonal sequence, the color invariant and the common-column argument. The full AEC axioms and Booleanization appendix were not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-CH-Obstruction-to-a-Prescribed-Categoricity-Threshold-September-24-2026/paper.pdf §4, rank construction and §5, fixed patterns (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-CH-Obstruction-to-a-Prescribed-Categoricity-Threshold-September-24-2026/build/sections/04-endpoint.tex#L15-L162) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-CH-Obstruction-to-a-Prescribed-Categoricity-Threshold-September-24-2026/paper.pdf §5, pattern extraction and matrix split (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-CH-Obstruction-to-a-Prescribed-Categoricity-Threshold-September-24-2026/build/sections/03-categoricity.tex#L398-L580)
found: 2026-12-28
---

## Statement

PROVED. Work in ZFC. Let $\delta=\omega_1$, $\eta=\omega_2$. There are $f_\alpha:\delta\to\delta$ for $\alpha<\eta$ with $f_\gamma<f_\alpha$ off a countable set whenever $\gamma<\alpha$. For every nonempty finite $X\subset V_\eta$ one can choose countable $D_X\supset X$ in $V_\eta$ (as a subset), increasing under inclusion, on which membership is extensional. Tag $z\in D_X$ by $f_{\mathrm{rank}(z)}(\beta)$. Off a countable set of columns $\beta$ depending on $X$, membership strictly increases tags throughout $D_X$ and all subdiagrams.

Here is the obstruction. Let $S=2^\omega/{=^*}$ (eventual equality). A color at arity $k$ codes a countable quotient of the labels $(J,i)$, $\varnothing\ne J\subseteq[k],\, i<\omega$, with extensional relation, strictly increasing tags in $\delta$ and distinct singleton labels $(\{j\},0)$. Require equality, relation and tags on each subtuple to be exactly the restricted diagram under increasing reindexing. Reserve failed tests for invalid codes. With $\aleph_1$ columns and one $S$-valued profile per finite increasing tuple, require every tuple and all its restrictions to pass outside a tuple-dependent countable set. Under CH this is achievable on $|V_\eta|=\beth_\eta$ indices, impossible on $\beth_{(2^{\aleph_1})^+}$ or more.

## Why it works

CHECKED. Inject $\alpha$ into $\delta$ by $j_\alpha$. Set $f_\alpha(\beta)=\sup_{j_\alpha(\gamma)<\beta}(f_\gamma(\beta)+1)$. The supremum is countable. Close each $X$ under one fixed choice from each nonempty symmetric difference, iterating countably often. This is monotone and supplies extensionality witnesses. Enumerate each $D_Y$ with repetitions, starting singletons with their named point. Interpret label $(J,i)$ by the $i$th entry for that subtuple. Only countably many rank inequalities are needed. Countable diagrams admit codes in $S$.

PROVED upper obstruction. For $\xi=2^{\aleph_1}$, $\Lambda=\beth_{\xi^+}$, whole profiles cost at most $\xi$ colors. The paper proves finite-arity partition bounds below $\Lambda$. At each arity retain a color giving simultaneous homogeneous samples of unbounded size below $\Lambda$, possible since $\operatorname{cf}\Lambda>\xi$. Take one witness tuple per length and avoid their countably many bad sets together. This yields a single compatible diagram per arity. Transport to finite subsets of any larger order. Their direct limit remains extensional because distinguishing predecessors persist, and retains distinct singleton points. Tags force collapse into $V_\delta$, impossible for more than $|V_\delta|$ points. No nested samples are needed.

## Limits

CHECKED. To realize the colors without named origins use bit matrices with finite flips per row and per column. Column classes survive outside countably many columns. Conversely, any discrepancy on countably many whole columns can be absorbed by assigning entries $(n,k)$ with $k\le n$ to row $n$ and $n<k$ to column $k$, after first fixing the finite discrepancies elsewhere. This explains why a countable base forgets everything. CH identifies the example’s lower endpoint with the proposed threshold. The construction permits categoricity farther up.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no direct use. The local exceptions warn against interchanging a witness chosen for each observable with one common limiting phase. A countable diagonal argument needs its own uniformity or compactness.

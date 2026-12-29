---
name: Cartan trace obstruction to perfect factorization
does: Use corner dimensions to rule out a derived factorization through finite projective bimodules.
use_when: A character pairing must survive in a singularity category and the left regular module has finite injective dimension.
kind: rigidity
field: Homological algebra
status: proved
checked: Codex · Checked the coinduction argument and derived the simultaneous row-space test from the trace formula.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Tachikawas-second-conjecture-September-23-2026/paper.pdf §6.3–6.4
found: 2026-12-27
---

## Statement

PROVED · The paper treats a tensor square in characteristic two with left injective dimension at most four. CHECKED · The following general form follows by the same argument. Let $B$ be finite dimensional with $B/\mathrm{rad}(B)=k^n$, orthogonal vertex idempotents $e_i$ lifting the coordinate vectors, and $\mathrm{idim}_B B=d<\infty$. Put $D=\mathrm{Hom}_k(-,k)$ and use $(a\lambda b)(x)=\lambda(bxa)$. If the bimodule map $v:B\to DB$ factors in the derived category of $B^e=B\otimes_k B^{op}$ through a bounded complex of finite projectives, then
$$
(v(1)(e_j))_{j=1}^n\in
\operatorname{rowspan}_k\left((\dim_k e_i B e_j)_{ij}\right).
$$
Reduce the integers in $k$. In particular $v(b)=\chi(b)\chi$ for a coordinate character $\chi$ survives this obstruction whenever its coordinate vector lies outside that span, meaning that no such factorization exists.

## Why it works

CHECKED · Embed a bimodule $L$ in $\mathrm{Hom}_k(B,L)$ by $z\mapsto(c\mapsto cz)$, with $(a\phi b)(c)=\phi(ca)b$. Iterate on cokernels $d$ times. On $B\otimes B$ this coresolves the first factor, leaving the right copy free. The final cokernel on the left is injective by dimension shifting. Retracts and totalization therefore replace the intervening perfect complex by a bounded one in summands of sums of $DB\otimes B$. Positive Ext from $B$ into these terms vanishes by right restriction and coinduction. Positive Ext from these terms into $DB$ vanishes by left restriction and injectivity. Filter by terms to represent both derived arrows by chain maps. Their composite factors through the degree-zero term.

On one copy of $DB\otimes B$ the first arrow takes $1$ to $\sum c_i^*\otimes u c_i$ for a basis and dual basis. Indeed centrality means the corresponding linear operator is right linear. The second arrow is $\lambda\otimes c\mapsto\lambda b c$ by duality. Evaluation at $e_j$ gives $\mathrm{Tr}(L_{bu}R_{e_j})$. The radical part is nilpotent, and $L_{e_i}R_{e_j}$ projects onto the corresponding corner. The same coefficients work for every column. Sum over copies.

## Limits

A necessary test only. In the paper a column consists entirely of fours and the character gives one there. This is decisive in characteristic two. The subsequent passage to evaluated lifts also needs stable duality and compatible representatives, which I did not fully check.

## Tried on

- Nonzero stable evaluation (2026-12-27) — PROVED in §6 using the forbidden character factorization.
- Yang–Mills (2026-12-27) — ARGUED, no use seen. Multiplicity four remains positive in the real transfer trace.

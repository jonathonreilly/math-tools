---
name: A trace test with compressed shell information
does: Bound a doubled-period trace defect by the cost of revealing part of a separator and the opposite slice’s response to the rest.
use_when: A separator contains many variables that influence only one side of a cut.
kind: local-to-global
field: Statistical mechanics and information theory
status: conditional
checked: CHECKED the affinity and conditional inequalities by hand. Lean checked the four-cut arithmetic. Uniform Wilson bounds are open.
source: https://hexagonmath.org/2612.09449v1 Hübner, Lemmas 3 and 6, pp. 3–5. Extends patch-information (27 Dec scan §§13,17) here in Statement and Why it works.
found: 2026-12-29
---

## Statement

CHECKED by hand. On a standard Borel probability space take a nonzero symmetric pointwise nonnegative Hilbert–Schmidt kernel $K$. Draw $X,Y$ with joint density $J(x,y)=K(x,y)^2/\operatorname{Tr}K^2$ relative to two copies of the reference measure. Write $Y=(Y_i)_{i=1}^n$ and $H_i=Y_{<i}$. Assume a separator $S_i$ on the same probability space makes $X$ and $Y_i$ independent given $(S_i,H_i)$. Choose any measurable record $R_i=r_i(S_i,H_i)$. Dropping the index on $R,S,H$, put
$$
 c_i=\min\left\{\begin{aligned}
 &I(S;Y_i\mid H),\\
 &I(R;Y_i\mid H)+I(S;X\mid R,H),\\
 &I(R;X\mid H)+I(S;Y_i\mid R,H)
 \end{aligned}\right\}.
$$
One may take the infimum over records separately on each patch. Use nats, allowing $+\infty$. Then
$$
 h=-\log\frac{\operatorname{Tr}K^4}{(\operatorname{Tr}K^2)^2}
 \le 2 I(X;Y)\le 2\sum_i c_i.
$$
The last two choices charge opposite sides of the same cut. For independent fair bits $A,B$ take $X=A,Y=B,S=(A,B),R=A$. The first price is $\log 2$, the second zero.

CHECKED refinement. Reveal the entire separator in finitely many records $S=(R_1,\ldots,R_m)$. For $B_k=(H,R_{<k})$, let $I_b$ denote mutual information in the conditional law given $B_k=b$. A further valid price for this patch is
$$
 \sum_k \mathbb E_{B_k}\min\{ I_{B_k}(X;R_k), I_{B_k}(Y_i;R_k)\}.
$$
The cheaper side may change with the prefix.

## Why it works

CHECKED. Let $m$ be the common marginal density. The affinity with the product law is $A=\langle\sqrt m,K\sqrt m\rangle/\|K\|_{\rm HS}$. The fourth power is at most $\operatorname{Tr}K^4/\|K\|_{\rm HS}^4$ by the operator norm bound. Jensen under $J$ gives $\log A\ge-I(X;Y)/2$. Expand information in reveal order. Adjoining $R$ to $X$ increases each term to $I(R;Y_i\mid H)+I(X;Y_i\mid R,H)$. The conditional Markov property survives this record, so the second term is bounded by $I(S;X\mid R,H)$. Adjoin $R$ to $Y_i$ for the other orientation. Direct data processing gives the first price.

For the refinement, at each prefix the two ways of adjoining the next record leave exactly the same residual $I(X;Y_i\mid B_k,R_k)$ after averaging. Take the smaller initial term before averaging. Telescope until conditional independence gives zero. See [channel-length](channel-length.md) for a cost per scalar and [Lean](../work/FisherBudget.lean) for the abstract induction. The [full-slice test](link-response.md) uses one side throughout.

PROVED in the paper for Ising spins, patches can be pinned successively while retaining a comparison across a separating region. The information calculation here extends the earlier library test. It is separate from that paper’s theorem.

## Limits

Do not remove the prefix. If $Y_1,Y_2$ are independent fair signs and $X=Y_1Y_2$, both marginal prices $I(X;Y_i)$ vanish but the second conditional information is $\log 2$. For a factor graph, check separation in the graph of interacting variables with the prefix fixed. Coarsening a shell alone can destroy separation. The second price must include the residual channel even if the record itself is independent of the patch.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, priority test. At common coupling, let $z_j$ be the log partition function with $j$ sides $2D$ and $4-j$ sides $D$, $0\le j\le4$. For even $D\ge4$, cut along the next short direction. With the usual positive symmetric transfer representation, $K_j=T_j^{D/2}$ gives $h_j=2z_j-z_{j+1}$. Put $C_j=\sum_i c_{ji}$. CHECKED
  $$
  16z_0-z_4=8h_0+4h_1+2h_2+h_3\le2(8C_0+4C_1+2C_2+C_3).
  $$
  Each $C_j\le1/3000$ suffices. With patches of side $D/2$ there are $8,16,32,64$ patches on the successive three-dimensional slices. A common per-patch bound $1/192000$ suffices even using 64 for every cut. Counting correctly gives the larger allowance $1/51200$ since $8\cdot8+4\cdot16+2\cdot32+64=256$. This also works for the mean within each cut. The earlier $1/12800$ mean on 64 patches pays for one cut at $1/100$. See [Lean arithmetic](../work/ShellBudget.lean) and [log](../work/ShellBudget.log), plus the [rectangle count](../work/RectangleBudget.lean) and [log](../work/RectangleBudget.log).
- ARGUED, open. Use shells at distance $\lfloor D/4\rfloor$ in plaquette adjacency, checking they screen the two slices. Pin all earlier patches and first try a record leaving a single [relative angle](angle-response.md). If the two terms in the chosen orientation together exceed $1/(200\cdot 2^{3-j})$ on even one patch, that choice cannot meet the full weighted budget. A failure of all records tested does not exclude other bounds.

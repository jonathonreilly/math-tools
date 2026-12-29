---
name: Sum close-factor deletions by a directed forest
does: Closes a high positive moment with summable additive decorrelation errors and a weighted close-pair estimate.
use_when: Products mix many scales and removing one near duplicate can make its surviving partner disappear later.
kind: bound
field: Harmonic analysis and probability
status: proved
checked: Codex checked the abstract accounting, including repeated factors, the error branches and the interpolation exponents. The source's mask construction and maximal theorem were not rederived.
source: https://doi.org/10.5281/zenodo.25639955 §7, Theorem 7.3 and Lemma 7.4, pp. 21–23. Inputs in Theorem 3.2 and Lemmas 6.1, 7.1–7.2.
found: 2026-12-28
---

## Statement

**CHECKED abstraction of the PROVED reduction.** Fix $q>1$, an integer $n>\max(2,q)$ and $H\ge1$. A finite family of maps $T$ has weights $\lambda_T>0$, depths $m_T$, and axis-parallel cube tiles $P\subset\mathbb R^d$ with integer bands $0\le a\le m_T$, $2^a\le H$. Each tile has bounded nonnegative densities $F_k$ on it, $a\le k\le m_T$, with $F_a=2^a$ and $F_k\le2^k$. Take finitely many tiles and set
$$
Z=\sum_{T,P}\lambda_T F_{m_T}\mathbf1_P,\qquad
A=\sum_{T,P}\lambda_T 2^a\mathbf1_{3P}.
$$
Suppose $\|A\|_1\le CV$ and $\|A\|_n\le CV^{1/n}H^{1-q/n}$, $V>0$. Require the following rules, uniformly for all ordered $n$-tuples including repeats. Freeze the original positive-volume intersection $J$, shortest tile $I$ of side $\ell$ (break ties by slot), and distinguish that slot.

1. At most $B$ tiles per map of side $\ge\ell$ meet $I$ in positive volume.
2. Start at terminal depths and process the greatest lexicographic level $(m_T,k)$ first. Exit at $a$ for $2^a$. An earlier local exit is allowed at a depth determined uniquely by the tile, map and $\ell$, provided $F_k\le C\fint_{7I}F_{m_T}\mathbf1_P$ on $J$. The distinguished slot never takes this exit.
3. Close pairs at the same top level may lose one factor for $2^k$, retaining the distinguished slot if present. With closeness between maps of equal depth, assume $\sum_k 2^k\sum_{S\text{ close to }T\text{ at }k}\lambda_S\le C$ for every possible parent $T$.
4. After exits and deletions, when the top group is pairwise separated, the integral over $J$ of the remaining product is bounded above by the same integral with **all** top depths decreased by one, plus $\epsilon_{m,k}\ell^d$. This applies also with the lower factors present. Require $\epsilon\ge0$, $\sum_{m,k}\epsilon_{m,k}\le C$.

Then $\int Z^n\le C' V H^{n-q}$ with $C'$ depending only on $B,C,d,n,q$.

## Why it works

**CHECKED.** Expand the moment. Use deterministic choices for each tuple. Every deletion points to a longer surviving parent and so gives a forest. Each averaging step creates a terminal error and one continuing term. There is at most one error at a given level per tuple. Keep $I,J$ fixed even after the distinguished factor exits.

Bound the final volume by $\int_I1$ and use this same expression in the errors. Fix the distinguished tile and $x\in I$. Sum deleted leaves inward, paying at most $BC$ for each child, even if its parent is later deleted. Every other root still alive in an error costs only its weight, bounded by $\lambda_T2^a$. These roots and constant exits sum to at most $A(x)$ per slot since $3P\supset I$. Local exits sum to $C MZ(x)$ per slot, where $M$ is the uncentered cube maximal operator. The common averaging cube and unique exit depth avoid an extra level count. Summing over the distinguished tile supplies one more $A$.

Thus for fixed forest and types, with $j$ local roots and $b$ ordinary roots besides the distinguished one, bound the result by a constant times
$$
e\int A^{1+b}(MZ)^j,\qquad b+j\le n-1,
$$
where $e=1$ for the final term or $\epsilon_{m,k}$ for an error. Sum the finitely many forest types and the error weights. Hölder gives powers $\alpha=(n-1-b-j)/(n-1)$ of $\|A\|_1$, $1+b-\alpha$ of $\|A\|_n$ and $j$ of $\|MZ\|_n$. The reciprocal exponents sum to one. Use the **CITED** $L^n$ maximal inequality and $H\ge1$. With $D=V^{1/n}H^{1-q/n}$ the bound becomes $C'D^{n-j}\|Z\|_n^j$. Since $j<n$, divide or absorb.

## Limits

**CHECKED.** Nonnegative coefficients justify forgetting the chronology when enlarging sums. Conditional expectations of products alone need not survive multiplication by earlier mask-dependent exits. The separated-product bound must already hold for the realized densities, or an appropriate conditional replacement must be proved.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), conditional.** For positive replica likelihoods, first try an estimate for all insertions in one block before separating the rest. Test the weighted sum over partners of a single fixed insertion. Divergence with the cutoff, or a decorrelation estimate losing a factor at every depth, ends this proposal. No positive tile representation for the required error has been established.

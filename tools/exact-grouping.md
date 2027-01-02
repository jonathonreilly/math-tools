---
name: Exact mixtures of balanced equal-weight blocks
does: Decomposes a finite law into uniform blocks with a common dimension-free bound on the error of every block mean.
use_when: A nonlinear estimate works only on well-balanced samples but linear charges must still average exactly.
kind: concentration
field: Hilbert space geometry and convexity
status: proved
checked: Codex rederived the exchange bound and strengthened it, then obtained the conditional purity test below. The source's formalization was not run. Lean checked the final scaled impurity inequality, tolerance and orthogonal example.
source: https://github.com/fabricefoy/math/blob/d65daca5e8b490c75e4e24b9f5977c1b62060774/preprints/depth-stability/depth-stability.pdf §3, p. 4, exact grouping lemma
found: 2026-12-28
---

## Statement

**PROVED.** Let $p$ be a probability law on finitely many labels, $v_x$ vectors of norm at most $R$ in a real Hilbert space, $\mu=\sum p_xv_x$, $N\ge1$ integral. There is a law on blocks $B=(x_1,\ldots,x_N)$, repetitions allowed, with
$$
\mathbb E_B\,\frac1N\sum_i f(x_i)=\sum_x p_x f(x)
$$
for every function of a label. Every used block has $\|\bar v_B-\mu\|\le2R/\sqrt N$.

**CHECKED · Strengthening.** One law simultaneously gives
$$
\operatorname{diam}\{\bar v_B:B\text{ used}\}\le\frac{2R}{\sqrt{2N-1}},\qquad
\mathbb E_B\|\bar v_B-\mu\|^2\le\frac{\mathbb E_p\|v_x-\mu\|^2}{N}.
$$
The diameter also bounds each error.

## Why it works

**CHECKED.** Over the compact simplex section preserving $p$, minimize the mean squared norm of the sum in a block. Constant blocks show feasibility. Independent sampling is another feasible law and gives the displayed variance bound. For used blocks of means $a,b$, exchange labels $x,y$ between equal positive amounts of their masses. Minimality gives
$$
N\langle a-b,v_x-v_y\rangle\le\|v_x-v_y\|^2 .
$$
Average over all pairs of positions. The paper uses $4R^2$ on the right. Retain the cross term to get $N\|a-b\|^2\le2R^2-2\langle a,b\rangle\le2R^2+\|a-b\|^2/2$. Convexity now compares each block to the common mean.

## Limits

The positions can be exchangeable by shuffling. Independence generally fails. A statement about a single favorable block discards exact preservation of the law. For example, a rare orthogonal state can occur inside an admissible block regardless of how unlikely it is. A per-label charge can pay for such a block.

## Tried on

- Yang–Mills (2026-12-28) · **CHECKED, conditional reduction.** For each successive axis doubling of a periodic rectangle with a positive transfer operator $T$, let $F=T^D$ be nonzero trace class and $\sigma=F/\operatorname{Tr}F=\mathbb E P_x$, where $P_x$ are rank-one orthogonal projectors. One countable ensemble uses the normalized nonzero columns of $F^{1/2}$ in any orthonormal basis, weighted by squared column norms divided by $\operatorname{Tr}F$. Use real Hilbert–Schmidt space and $v_x=(P_x,h_x)$ with $\mathbb E h_x=0,\ \|h_x\|\le1$. Choose any integrable real charge $g_x$ of mean at most zero. Set $N=3004$. A sufficient **open** estimate on blocks of labels from the support is
$$
\|\bar h_B\|\le1/27\quad\Longrightarrow\quad
1-\operatorname{Tr}(\bar P_B^2)
=\frac1{N^2}\sum_{i,j}(1-\operatorname{Tr}(P_{x_i}P_{x_j}))
\le\frac1{3002}+\bar g_B .
$$
Here $R^2\le2$, so all used blocks qualify since $8/6007<1/27^2$. Write $L=1-\operatorname{Tr}\sigma^2$. The variance decomposition and the strengthened lemma give
$$
L=\mathbb E(1-\operatorname{Tr}\bar P_B^2)+\mathbb E\|\bar P_B-\sigma\|_{\rm HS}^2
\le1/3002+(L+1)/3004,
$$
so $L\le1/1501$. For countably many labels restrict and renormalize on growing finite sets. The conditional $h$-mean tends to zero, fitting the strict tolerance, and the conditional charge mean tends to its true value. Pass to the limit. The axis cost is $-\log\operatorname{Tr}\sigma^2\le\log(1+1/1500)$. The four weights $8,4,2,1$ give at most $1/100$.
- **CHECKED · First test.** With zero charge, take a half-and-half block of two projectors with opposite controls. Squared vector overlap below $1-1/1501$ kills the proposed block bound. In particular an eigenbasis with zero controls fails as soon as there are two states.
- **CHECKED · Wilson example.** [Continuous extension, cost of exceptional columns and center-twist test](../work/2026-12-26/b32/Transfer.md). In an even Wilson rectangle let $E$ require $m\ge4$ specified edge-disjoint spatial plaquettes to have angle at most $1/(8\sqrt{1+\beta})$. One-link conditioning gives $\Pr(E)\le12^{-m}$, so $g=2(1_E-12^{-m})$ pays every ordered pair touching $E$. With this charge and center-odd controls, a paired block outside $E$ fails for fixed sides as $\beta\to\infty$. **ARGUED, open** on the growing physical sequence. Test the twisted two-column overlap there first. The fixed-side argument loses a volume factor.
- Approximate Carathéodory theory (2026-12-28) · **CHECKED** the construction preserves arbitrary side expectations across the mixture, even for irrational original weights.

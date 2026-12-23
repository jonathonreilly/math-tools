---
name: Latin-square scheduling of conditional entropy losses
does: Bound the average total correlation of a random unrevealed sample despite correlated choices of side information and reveal depth.
use_when: Adding one auxiliary observation and withholding another both change the law at a selected prefix.
kind: bound
field: Information theory
status: proved
checked: CHECKED by Codex by telescoping the three differences with the two selector indices held fixed in turn.
source: [118 · conditional total correlation lemma](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000118-secret-sharing-superlinear-shares/tex/superlinear.tex#L87-L121)
found: 2026-12-22
---

## Statement

**PROVED.** Take jointly finite-valued variables $P=(p_a)_{a=1}^m,Q=(q_b)_{b=1}^m,Y=(y_i)_{i=1}^{2m},W$, with no independence assumption. Use a Latin square $r_{ab}$ with symbols $0,\ldots,m-1$. Choose $a,b$ independently uniformly and order $Y$ uniformly, independently of all variables. For each such choice set
$C=(W,p_a,Q\setminus q_b,Y_{[1,r_{ab}]})$ in this order of $Y$. Let $Z$ be the next $T$ variables, $1\le T\le m$. Put $\Lambda_A=\sum_{v\in A}H(v)$. Then
$$
\mathbb E_{a,b,\text{order}}\left[\sum_{i=1}^T H(Z_i\mid C)-H(Z\mid C)\right]
\le\frac{(T-1)(\Lambda_P+\Lambda_Q)+T(T-1)\Lambda_Y/4}{m^2}.
$$
The expectation is over choices of indices and order applied to conditional entropies, with choices known.

## Why it works

**CHECKED.** Write $h_A(r)$ for the mean next entropy after $r$ reveals, always given $W$ and the extra variables $A$. With $A=(Q\setminus q_b,p_a)$ the left side at fixed $a,b$ after averaging the order is $\sum_{j=1}^{T-1}(h_A(r)-h_A(r+j))$. Enlarge this difference to
$$
[h_{Q\setminus q_b}(r)-h_Q(r)]+[h_Q(r)-h_Q(r+j)]+[h_Q(r+j)-h_{Q,p_a}(r+j)] .
$$
At fixed $b$, summing the first bracket over $a$ uses every depth once and costs at most $H(q_b)$ by completing the chain rule over all depths. At fixed $a$ the last one costs at most $H(p_a)$ by the shifted chain. The middle sum over $b$ telescopes at fixed $a$ and costs at most $j\Lambda_Y/(2m)$. Sum over the remaining index and $j$.

## Limits

The bound is on average, including averaging the values conditioned on. Replacing the Latin square by a constant lets a single entropy drop be charged repeatedly. For continuous variables the separate entropies need not have the required properties.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Randomly order quantized gauge-invariant patches of a slab. Two index sets choose a boundary pin to add and one to omit. Try $r=(a+b)\bmod m$. The bound vanishes for bounded patch alphabets and $T=o(\sqrt m)$. Kill this use if a separator requires order $m$ patches or conditioning on atypical exterior values. Small average dependence of a sample cannot exclude a collective winding mode.

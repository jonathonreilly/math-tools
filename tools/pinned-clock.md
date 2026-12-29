---
name: Encoding congruence exclusions in a pinned periodic clock
does: Turn a residue cover into a strict gap for a continuous maximin while controlling the exact number of constraints.
use_when: An extremizing time is pinned near a rational grid and extra tests can use the grid numerator.
kind: construction
field: Diophantine approximation and complexity
status: proved
checked: Codex checked the lifting argument, distinctness, margin and scale count. The full rephasing case split, uniform prime estimates and Lean files were not replayed.
source: https://doi.org/10.5281/zenodo.25643511 Archive paper/paper.pdf, §§2–5, Theorems 7 and 10 and Corollary 12, pp. 3–7
found: 2026-12-28
---

## Statement

**PROVED.** Write $f(t)=\min_{u\in U}\|ut+s_u\|_{\mathbb R/\mathbb Z}$ for finitely many distinct positive integer speeds with rational shifts. Suppose $\max f=1/N$ at $a_0/D$, and $f(x)\ge1/N-\eta$ forces $|x-a/D|\le\eta$ for some integer $a$. Here $D\ge1,N\ge2$ are integers and $0<(D+1)\eta\le1/N$. Let $L$ be a positive integer coprime to $D$. Given $R$ triples $(\rho,Q,c)$ of integers with $2\le Q\le N$, $Q\mid L$, $1\le c<Q$, $\gcd(c,Q)=1$ and distinct $(Q,c)$, use the following speed and shift pairs for any $n\ge |U|+R$.

- $(Lu,s_u)$ for each old constraint.
- $(cDL/Q,-c\rho/Q)$ for each triple.
- $(DLu',1/2)$ for successive integers $u'>\max U$ until there are $n$ constraints.

The resulting maximum equals $1/N$ if some integer escapes all residues $\rho\bmod Q$, and is strictly below $1/N-\eta$ otherwise.

## Why it works

**CHECKED.** For a missed $y$, solve $a_0+Dm\equiv y\bmod L$ and take $Lt=a_0/D+m$. Each new residue test is at least $1/Q$ and every pad has value $1/2$. Conversely near the top write $Lt=a/D+\theta$. A class covering $a$ makes its test at most $cD\eta/Q<D\eta\le1/N-\eta$. Compactness upgrades pointwise failure to a strict gap. Reduced fractions give distinct gadget speeds and coprimality separates them from the scaled clock.

**PROVED** exact-size implementation using a **CITED** rephasing construction. For $M=n+1\ge97$, start at speeds $2,4,\ldots,2(M-1)$ with zero shifts. Choose $R$ positive odd $b$ with $96b+3\le M$ and no ratio three. Per $b$ remove $8b,32b,192b$, shift $12b,24b,48b,96b$ by $(1+1/M)/2$, shift $16b,64b$ by $-1/M$, add $3b,9b$ with shift $1/4$. This frees one slot each. The least failing even speed would have odd nearest integer if modified, since its half otherwise fails earlier. The source checks the modified multiples and deduces $\|2jx\|\ge1/M-2\eta$ for every old $j$ near the maximum. Pigeonholing the first $M+1$ multiples of $2x$ and using inverse residues pins the numerator. Take $N=M,D=2M,a_0=1,\eta=1/(4M^2)$.

## Limits

**CHECKED.** Moduli sharing a factor with the grid denominator can obstruct lifting. Slot count and phase choices matter. This says nothing about the same threshold with all phases prescribed to be zero.

## Tried on

- **ARGUED · Lonely runner conjecture (2026-12-28), open for the unshifted problem.** The added quarter phases cannot all be removed unless a common time translation solves every phase congruence. Test this before transferring the reduction.
- **ARGUED · Yang–Mills (2026-12-28), no use seen.** There is no pinned one-dimensional maximizing parameter in the Wilson integral.

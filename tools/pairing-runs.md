---
name: Two pairing states in a fourth moment
does: Bound a four-path trace by charging changes of pairing and summing isolated coincidences exactly.
use_when: A moment expansion forces two pairings per layer and matching path labels across interfaces.
kind: counting
field: Algebraic complexity
status: proved
checked: Codex counted the switch loss, checked the isolated-site fibers and derived a finite run bound.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Homogeneous-depth-five-lower-bounds-for-iterated-matrix-multiplication-September-25-2026/Homogeneous-depth-five-lower-bounds-for-iterated-matrix-multiplication-September-25-2026.pdf §4, four paths and occupation moments, §5, word sum
found: 2026-12-26
---

## Statement

PROVED, with the following CHECKED sufficient conditions. On $n\ge2$ positions mark a nonadjacent set $V$ of size $k$ and let $U$ be the rest. Fix $0<\alpha<1$, $\beta>0$, $\alpha^{-1}\le\sqrt n$. Suppose for every interval $I$,
$$\alpha^{-|I\cap V|}\beta^{|I\cap U|}\le n e^{\eta |I|},\qquad\eta\ge0.$$
For a word in $N,D$ let $w$ count switches, $d_V,d_U$ count $D$ in the indicated sets and $h_i$ count neighboring $N$ positions. The sum over all words of
$$n^{-w}\alpha^{-d_V}\beta^{d_U}\prod_{i\in V:\,\tau_i=N}(1+\alpha^{-1} n^{-h_i})$$
is at most
$$(1+2/n^2)^k(1+\sqrt n)^2(1+1/\sqrt n)^k n e^{\eta n}\,2(1+n^{-1/2})^{n-1}.$$

## Why it works

CHECKED. Turn every interior $DND$ centered in $V$ into $DDD$. For each eligible center in the image, reversing costs $(1+\alpha)/n^2$. All subsets are possible since no changed positions touch. Other interior correction factors are at most $1+1/\sqrt n$. There are at most $1+w/2$ runs of $D$, so use the interval estimate and sum over switch locations. The source interlaces $k$ marked positions with $\lfloor im/k\rfloor-\lfloor(i-1)m/k\rfloor$ unmarked positions after mark $i$, $m=n-k\ge k>0$. This bounds interval discrepancy $|I\cap V|-(k/m)|I\cap U|$ by $1+k/m$.

PROVED. For the matrix product map with some layers differentiated and others multiplied, the second trace of $F^*F$ forces $e_p-e_q=e_r-e_s$ on matrix entries in each layer. Either $p=q,r=s$ or $p=r,q=s$. Relax distinctness only after assigning weights. A switch leaves one free label instead of two at the shared vertex, hence $1/n$. Within the first pairing an entry collision costs $n^{-h_i}$ for fixed equal external labels. Nonadjacency makes the marked collision events independent.

## Limits

The source's weights use monomials divided by square roots of factorials. For uniform weak compositions of $t$ into $r$ parts the expectation of $\prod (M_i)_{\underline{d_i}}$ is $t_{\underline H}\prod d_i!/r^{\overline H}$, $H=\sum d_i$. This follows by extracting degree $t$ from $\prod d_i!x^{d_i}/(1-x)^{d_i+1}$. Independent geometrics of mean $t/r$ dominate only termwise for nonnegative falling-factorial expansions. I did not check the whole rank lower bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. A replica expansion could charge changes of invariant tensors. Failed as a direct transfer. The two normalized pairings of four fundamental SU(2) indices built from antisymmetric tensors have absolute overlap $1/2$ by contracting two indices twice. This cost stays fixed as the number of layers grows. A blocked estimate would need additional suppression.

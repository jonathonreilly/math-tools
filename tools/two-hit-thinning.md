---
name: Thinning affine parameter lists by two separated hits
does: Reduce a continuum of possible inputs to the exclusion of repeated joint hits at comparable precisions.
use_when: One parameter must avoid a limsup cover and different trials can hit at different levels.
kind: multiscale
field: Set theory and geometric measure theory
status: proved
checked: Inverse scale, incidence count and all-sublist quantifier by Codex
source: https://github.com/Javilop/erdos-1154-hausdorff-dimension/blob/c9394da51188b0cb56bebd542ae438b6a211f92c/paper.tex §2, Two-hit bound and following marking argument, §4, bound within an epoch
found: 2026-12-26
---

## Statement

PROVED finite step. Fix $C>0$, $0<t<1$, $q>1$, $0<\epsilon<1$ and $2qt+4\epsilon<b<b'<d$. For each $n$ take at most $2^{tn}$ dyadic intervals of length $2^{-n}$ with union $O_n$. For a sufficiently large integer $j$, $m=\lfloor q^j\rfloor$, use the bucket $m\le n<\lfloor q^{j+1}\rfloor$. On the binary mesh of $\lceil qm\rceil+3$ places in $[0,1]$ an input $x$ hits $(u,v)\in[-C,C]^2$ if $\operatorname{dist}(ux+v,O_n)\le(C+1)2^{-m}$ for some $n$ in the bucket. For any nonempty sublist of distinct ordered mesh pairs whose two entries differ by at least $2^{-\epsilon m}/2$, mark level-$m$ parameter squares meeting the double-hit sets of at least a $2^{-(b'-b)m}$ fraction of the list. At most $2^{b'm}$ squares are marked. Starting with all pairs, choose a parameter outside the marks and keep only double hits, repeating with updated marks. Any fixed integer $K>(2q+2)/(b'-b)$ steps empty the list.

## Why it works

The slope-intercept map to the two values has inverse norm $O(2^{\epsilon m})$. There are $O(m2^{qtm})$ enlarged targets of size $O_C(2^{-m})$. Even two different target levels cost at most $O_C(m^2 2^{(2qt+2\epsilon)m})$ squares per pair. Count incidences in the other order. CHECKED. The initial pair count is at most $2^{2qm+O(1)}$ and each rejection multiplies this by at most $2^{-(b'-b)m}$. To rule out double hits at **any** $K$ chosen positions in a longer list, mark for every sublist of previous positions of size below $K$, as in the paper.

## Limits

A selection outside all marks still has to be justified. One bounded set of dimension $>d$ cannot be covered at arbitrarily large levels by $2^{b'm}$ squares per level, but proliferating histories need their own cost estimate. The forcing proof uses norm-controlled finite tables, fusion and reflection of old parameters. I did not audit cardinal preservation or the CITED dimension theorem.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Two values of a Wilson observable do not determine the remaining boundary parameters by an affine inverse.
- Erdős 1154 (2026-12-26) · ARGUED. The finite bound supports the negative consistency direction in this paper. Its use for arbitrary rings depends on the surrounding model of set theory.

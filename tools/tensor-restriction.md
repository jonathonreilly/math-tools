---
name: Preserving a tensor image by random restriction
does: Find a large second-factor subspace whose entire image survives a short random graph in the first factor.
use_when: The total rank is small but the two tensor factors can have very different dimensions.
kind: algebraic
field: Finite linear algebra
status: proved
checked: Codex checked the dual count, the fixed top block and the failure exponent by hand
source: Note 000065 [Lemma 14.1, p. 23](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000065-pke-from-planted-xor/pke-from-planted-xor.pdf)
found: 2026-12-22
---

## Statement

**PROVED.** Let $1\le d\le r$, $8r\le N$ be integers. Fix a linear map $E:\mathbb F_2^N\otimes\mathbb F_2^d\to W$ of rank $\le rd$. Draw $V$ with $8r$ columns by stacking $I_{8r}$ above an independent uniform binary matrix. There is a deterministic $K\subseteq\mathbb F_2^d$ of dimension $\ge d/2$ such that with probability at least $1-2^{1-5r}$,
$$E(\operatorname{im} V\otimes K)=E(\mathbb F_2^N\otimes K).$$
This is the stronger intermediate conclusion in the proof.

## Why it works

Minimize $\rho(K)-2r\dim K$, where $\rho(K)=\dim E(\mathbb F_2^N\otimes K)$. Testing the whole space gives value at most $-rd$. Hence $\dim K\ge d/2$, and passing to any codimension-$i$ subspace $K'$ loses at most $2ri$ image dimensions.

**CHECKED.** Regard the dual image on this restriction as $N\times\dim K$ matrices. At most $2^{id}$ kernels of codimension $i$ are possible, by specifying $i$ linear forms. For a fixed kernel the space vanishing on it has dimension $\rho(K)-\rho(K')$. So there are at most $2^{3ri}$ rank-$i$ matrices. If the restriction kills such a matrix $F$, its top rows must be combinations of its bottom rows, which therefore have rank $i$. Each random column must realize a specified value of an onto rank-$i$ map. Failure for this witness costs at most $2^{-8ri}$. Sum the geometric series over positive $i$. Injectivity on the dual image gives the equality.

## Limits

The space is chosen for a fixed $E$ before drawing $V$. There is no simultaneous guarantee for maps selected after seeing it. Rank preservation has no singular-value guarantee. No formal replay.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, untested.** For a finite binary incidence model of center constraints, check the rank budget before attempting to compress a cut. Failure of $d\le r\le N/8$ kills this use. Even success retains only parity data, with no control of the real transfer weights or the continuum trace. No direct use for the gap seen.

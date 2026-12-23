---
name: Detecting sparse binary moments by odd fibres
does: Certify that a truncated binary moment functional needs more than D points by a rank test or random projection.
use_when: A short parity representation is suspected but the ambient dimension precludes a support search.
kind: rigidity
field: Coding theory and finite geometry
status: proved
checked: Codex checked the plateau argument, contraction probability and triangular rank recursion.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000204-testable-codes-log-redundancy/testable-codes-log-redundancy.pdf (§§4–5, pp. 10–12, Lemmas 5.1–5.2)
found: 2026-12-22
---

## Statement

**PROVED.** Let \(D\ge1\) be integral, \(h=D+2,\ m=(D+1)h\), and \(K\ge m2^{(D+1)m}\) even. On a finite \(\mathbb F_2\)-vector space \(X\), let \(w\) be linear on polynomial functions of degree at most \(K\), with values in \(\mathbb F_2\). Its weight is the fewest point evaluations summing to \(w\). Then
\[
 \operatorname{wt}(w)>D\quad\Longleftrightarrow\quad
 \operatorname{rank}_{\mathbb F_2}(w(fg))_{\deg f,\deg g\le K/2}>D,
\]
using bases of those polynomial spaces. In this case a uniform affine \(\psi:X\to\mathbb F_2^K\) has more than \(D\) buckets \(y\) with \(w(1_{\psi=y})=1\) with probability at least \(1/4\).

## Why it works

**PROVED.** If some \(m\)-coordinate map has \(D+1\) specified odd buckets, their joint indicator is a nonzero Boolean polynomial of degree at most \((D+1)m\) in the map entries. Its support fraction is at least \(2^{-(D+1)m}\). Independent blocks amplify.

Otherwise the maximal number of odd buckets must plateau across some \(h\) successive extra coordinates, since the maximum is nondecreasing and at most \(D\). At a maximizing map every odd bucket must refine to exactly one odd subbucket, and even ones to none, for *every* choice of the \(h\) affine coordinates. The singleton's coordinates are the first moments on its bucket. Thus all moments through degree \(h\) agree with a sum of at most \(D\) point masses.

**CHECKED.** Subtract those masses. The first nonzero degree \(l>h\) gives an alternating multilinear form because repeated affine factors reduce degree. With \(j\) slots left its contraction kernel has codimension at least \(j\), as seen on a witnessing tuple. Success probability is at least \(\prod_{j=1}^l(1-2^{-j})>1/4\) (keep the first two factors and bound the tail by \(1-1/4\)). On success all \(2^l\) buckets are odd for the residual, losing at most \(D\) on restoration.

For a support of size \(s\) on \(a+b\) bits the degree-\((a,b)\) pairing has rank at least \(\min(s,a+1,b+1)\). Split by a nonconstant bit \(x\), use row factors \(x,1\) and column factors \(1,1+x\). The triangular blocks have budgets \((a-1,b),(a,b-1)\). A point indicator proves the nonempty base case. Pull back through \(\psi\). The opposite direction follows from summing rank-one matrices.

## Limits

This sufficient degree is enormous. The argument uses parity exactly. I did not check the later covering-space and local correction theorems.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED.** No direct use for real pressures. If classifying sparse binary center defects, test whether the available moments reach the required degree before invoking the converse.

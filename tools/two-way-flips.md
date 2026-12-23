---
name: Conditional flip energy of a formula
does: Bounds the second moment of a conditional change probability by two one-leaf probabilities times formula size.
use_when: One perturbation inserts an object and its reverse deletes a uniformly chosen object.
kind: bound
field: Proof complexity
status: proved
checked: Hand derivation of the rectangle inequality and a sharper directional version by the reader. The Frege simulation was not replayed.
source: Khrapchenko bound, steps 1–3 https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000169-frege-superquadratic-lower-bound/tex/notice.tex#L71-L97 | Two places https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000169-frege-superquadratic-lower-bound/tex/notice.tex#L98-L119
found: 2026-12-22
---

## Statement

PROVED · Let \(X,Y\) be coupled finite inputs. A De Morgan formula \(F\) has \(L\) literal occurrences, with one Boolean reading per occurrence on either input. For every occurrence, conditional on any supported \(X=x\), its readings disagree with probability at most \(p\), and conditional on any supported \(Y=y\), with probability at most \(q\). Write \(h(x)=\Pr[F(X)\ne F(Y)\mid X=x]\). The rectangle argument gives
\[
\mathbb E h(X)^2\le 2Lpq .
\]
This is the probability that two conditionally independent perturbations both change the answer. In the note the two prices are \(1/N\) and \((21\mu+2)/N\). CITED · The formula lower-bound method is classical. The use here is to control a pair of distant detections sharing a random background.

## Why it works

CHECKED · On the full Cartesian product, route an unequal pair down the tree. For AND have the side with value zero choose its first zero child. For OR the one side chooses its first one child. Fix the direction of the initial disagreement. The leaves partition those pairs into at most \(L\) rectangles \(A_i\times B_i\) with a differing literal.

In fact one can save the 2. For a fixed direction let \(h_i\) be the conditional rectangle mass and \(h_*=\sum h_i\). Write \(b=\Pr(Y\text{ has the opposite output})\). Then \(h_i\le p\), \(\mathbb E h_i\le q\Pr(Y\in B_i)\), and
\[
(\mathbb E h_*^2)^2
\le Lpq\sum_i\mathbb E[h_*^2\,1_{A_i}(X)]\Pr(Y\in B_i)
\le Lpq\, b\,\mathbb E h_*^2.
\]
For the first inequality expand \(\mathbb E h_*^2=\sum_i\mathbb E h_* h_i\), use Cauchy–Schwarz on each \(A_i\), then on the sum, and use \(\mathbb E h_i^2\le p\mathbb E h_i\). The last inequality uses an independent copy of \(Y\) and disjointness on the full product. Sum over directions. Their \(X\)-supports are disjoint and their \(b\)'s add to one. This gives \(Lpq\) including the zero case, with equality for one surely flipped literal.

## Limits

CHECKED · One-sided marginal influence does not suffice for the argument. The partition must work off the support of the coupling. Count leaf occurrences after expansion. A primitive parity gate on \(L\) bits with one uniformly flipped bit would give \(p=q=1/L\) and \(h=1\), defeating the estimate.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. A pair of separated detections in a Boolean bad-block test could share a background. Kill the application if the reverse probability given a rare defect is order one, or if the two updates are dependent after conditioning. No transfer to the continuous Wilson trace is known.
- Frege lower bounds with parity (2026-12-22) · CHECKED, failed for unrestricted parity by the one-bit test above.

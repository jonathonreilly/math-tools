---
name: Connected witnesses for random Hankel bands
does: Bound the chance that Bernoulli-selected rows of a band matrix sharing one random sequence are linearly dependent.
use_when: Cross-row independence fails, but contiguous windows have monotone starts and new rightmost variables.
kind: bound
field: Random matrices
status: proved
checked: CHECKED by Codex by the triangular pivot argument and endpoint averaging. No floating-point optimization used.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000025-kem-from-constant-noise-lpn/tex/compression.tex#L16-L20 window definition | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000025-kem-from-constant-noise-lpn/tex/compression-proof.tex#L44-L59 rank lemma and proof
found: 2026-12-22
---

## Statement

**PROVED** with width 192 in 000025. **CHECKED** width-independent form. Take \(l\) rows over \(\mathbb F_2\), each with an integer window \([s_i,s_i+w)\) of the same positive width, \(s_i\) nondecreasing. At column \(c\) inside it put \(\beta_{i+c}\), using a single sequence of independent fair bits, and zeros elsewhere. Include each row independently with probability \(a\), independently of the sequence. For \(1\le x\le2,\ \gamma=1+a(x-1)\), the probability of rank loss is at most
\[
 la2^{-w}+\sum_{i<i'}a^2\gamma^{i'-i-1}x^{-(w+s_{i'}-s_i)} .
\]
If \(w+s_{i+j}-s_i\ge W+\lambda j\), the second term is at most
\(a^2 x^{-W}\gamma^{-1}\sum_{j=1}^{l-1}(l-j)(\gamma x^{-\lambda})^j\).

## Why it works

A nonempty zero sum has a component with connected window union summing to zero, since components have disjoint columns. Fix such a candidate with first and last rows \(i,i'\). At each covered column choose the latest participating row whose window has started. Equal widths ensure it still covers that column. Its bit index strictly increases with the column and all other indices in that column are smaller. Thus the sum contains \(w+s_{i'}-s_i\) independent fair bits by triangular elimination. Conditional on selected endpoints and \(r\) selected interior rows, the union bound is at most \(\min(1,2^{r-w-s_{i'}+s_i})\le x^{r-w-s_{i'}+s_i}\). Average \(x^r\) by the binomial formula. Singletons cost the first term.

## Limits

This bounds the existence of a dependence, without claiming the rows are independent random vectors. Equal widths, ordered starts and independence of the selection ensure the pivot and averaging steps. The note separately uses floating-point optimization for a sum over leaves. Its numerical conclusion is not certified here.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct use. The first test for a proposed strip expansion would be to order its variables and exhibit a fresh independent pivot in every column. Closed surfaces and constrained link products frustrate this.
- **Singularity of structured random matrices · ARGUED.** Try generalizing the connected-witness count to other shared-diagonal models. Dense square matrices may leave the bound trivial.

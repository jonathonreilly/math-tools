---
name: Linear valuation loss for integral tensor generation
does: Converts bounded rational generation into a uniform multiplier for products of integral invariants.
use_when: Rational spanning on short blocks is known but integral saturation may deteriorate with tensor length.
kind: algebraic
field: Invariant theory and algebraic cycles
status: proved
checked: Codex — checked weighted descent and the square of the hook product in the central sum
source: https://hexagonmath.org/2612.08338v1 §2, proposition on denominators at excluded primes
found: 2026-12-26
---

## Statement

PROVED. Let \(K=\mathbb Q\) or \(\mathbb Q_\ell\), \(R=\mathbb Z\) or \(\mathbb Z_\ell\) respectively. Let \(G\) act linearly on \(V/K\), dimension \(b>0\), with full lattice \(L\). Assume \(K[(V^\vee)^b]^G\) finitely generated. Suppose the rational invariant tensors in every degree are spanned by products on disjoint blocks of length at most \(h\), with arbitrary permutations. Put \(I_r=L^{\otimes r}\cap(V^{\otimes r})^G\), and let \(J_r\) use just such products from \(I_1,\ldots,I_h\), over \(R\). Then some fixed \(0\ne A\in R\) has
\[
 (r!)^2 A^r I_r\subset J_r\quad(r\ge1).
\]
Locally \(\ell^{er}\) suffices for integral \(e\ge v_\ell(A)+2/(\ell-1)\). Globally for connected reductive \(G/\mathbb Q\) one can use \(D^r\) for one integer \(D>0\).

## Why it works

PROVED. Identify inputs by tableau rows. Express the result via homogeneous integral generators \(f_i\) by eliminating \(x\) from \(y_i-f_i(x)\). A finite monic lex Gröbner basis admits positive integer weights making each replacement strictly decrease weight. Starting from degree \(r\) a branch has length at most \(r\max w_x\). CHECKED. A common denominator raised to this depth covers even a sum over all branches. Multilinearizing back gives row sums. Converting finitely many polarized generators into short blocks costs at most another fixed factor per slot.

For shape \(\lambda\) with at most \(b\) rows put the row sum on the left of the Young symmetrizer. Its conjugacy sum on the Specht component is scalar. CHECKED using the CITED hook formula. Its trace is \(r!H_\lambda\), dimension \(r!/H_\lambda\), hence scalar \(H_\lambda^2\). Multiply by \((r!/H_\lambda)^2\) and sum over shapes.

## Limits

The global improvement uses a separate uniform large-prime generation lemma, with CITED positive-characteristic invariant theory. I did not check those citations or the geometric examples. A valuation bound alone leaves infinitely many possible primes.

## Tried on

- Integral Hodge and Tate problems (2026-12-26) — PROVED in the paper for denominator control under the specified rational generation inputs. It does not establish rational algebraicity or remove every prime.
- Yang–Mills (2026-12-26) — ARGUED. No direct use. Even integral span with \(D=1\) permits huge coefficients and gives no operator norm control.

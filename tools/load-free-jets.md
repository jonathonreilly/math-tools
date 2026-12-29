---
name: Compiling a load-free interval by truncated power series
does: Bound homogeneous border circuit size by memory traffic independently of the number of local operations.
use_when: A rational straight-line computation may recompute freely but exchanges few words.
kind: comparison
field: Algebraic complexity
status: proved
checked: CHECKED by Codex by recounting exit events and checking the generic-line argument over an infinite field.
source: https://doi.org/10.5281/zenodo.25652520 §2 and §5.1 Lemma 3.1, pp. 4, 8–9
found: 2026-12-26
---

## Statement

**PROVED** (infinite-field version). Let $K$ be infinite, $P,M,d\ge1$. A finite time-ordered straight-line computation of a polynomial $F$ uses $P$ processors with $M$ scalar words each, initially empty or input-loaded. Local field operations including rational division are free, all divisors formally nonzero. Count $L$ loads or receives and $S$ stores or sends in total, one per word at the relevant end. Let $g$ be the nonzero degree-$d$ part after substituting constants plus single variables or zero in the input coordinates. Then $g$ belongs to the Zariski closure of the degree-$d$ parts of division-free binary arithmetic circuits of size at most
\[
((2M-1)L+2S+P+2)\binom{M+d}{d}.
\]
Variables and scalars are free.

## Why it works

**CHECKED.** Move the constant base along a line to a point avoiding all poles and zeros of divisors. Off finitely many parameters every word has a Taylor expansion modulo degree $d+1$. Center the at most $M$ entry words per interval. A unit inverse uses a truncated geometric series. All exits are linear combinations of at most $B=\binom{M+d}d$ common monomials in those centered words. Forming centered entries and monomials of degree at least two costs at most $B$ gates, each exit at most $2B$. There are $L+P$ intervals and at most $(M-1)L+S+1$ exits including retained words and final output. The homogeneous target varies polynomially along the line, so closedness gives the exceptional base too.

## Limits

The line needs a dense parameter set. Over a finite field work over an infinite extension and state where the closure is taken. A rational error with an input-dependent pole can survive a special slice. Strong lower bounds require a separate border-size theorem.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use identified. This limits data movement for exact symbolic arithmetic and does not control the error in a continuum partition function.
- Permanent versus determinant (2026-12-26) · ARGUED. A component lower bound would constrain communication. This direction supplies no circuit lower bound by itself.

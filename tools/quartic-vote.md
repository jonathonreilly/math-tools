---
name: Extremal error patterns of quartic Boolean voting
does: Identifies the optimal small-noise Boolean vote of binary degree at most four uniformly in its arity.
use_when: A polynomial degree budget constrains fault tolerance and high arity might mask rare failures.
kind: counting
field: Reliable computation
status: proved
checked: CHECKED parity, pair links, equality and the uniform conditional bound by hand.
source: https://hexagonmath.org/2612.05747v1 appendix on voting degree, four-error proposition and independent-error theorem
found: 2026-12-22
---

## Statement

PROVED. For a Boolean function $f$ of any finite arity and multilinear degree at most four over $\mathbb F_2$, flip each bit of a constant word independently with probability $0<p\le1/2000$. The average of the two error probabilities (wrong output relative to that constant) is at least $a(a(p))$, $a(p)=3p^2-2p^3$. A majority of three disjoint ternary majorities attains it for either constant.

## Why it works

CHECKED. If some $r\le3$ flips suffice, condition on them. Generate other flips by leaving sites free with probability $2p$ and using fair bits there. Each restricted error polynomial is nonzero at zero and has density at least $1/16$ by fixing everything outside a highest-degree monomial. Thus average error is at least $p^r/32>27p^4$.

Otherwise $f$ and $1+f(1+x)$ are homogeneous quartics with equal top terms. The family of monomials has odd size and every nonempty proper subset of size at most three has even incidence. Identify two used variables sharing no monomial, cancel duplicates and repeat. With at most eight remaining variables, padding to eight gives 35 winning four-sets by complementation. Otherwise every pair link is a nonempty even-degree graph with even edge count, hence has at least four edges. Each variable then occurs at least twelve times by counting its pair incidences and rounding to even. Thus at least 27 terms survive. Equality forces nine variables and no cancellation. Before any merge a used variable meets at least five others by a pair link, so occurs at least eight times. A final merge would give at least sixteen, impossible. On nine variables complementation now fixes all weight counts, matching the two-layer vote.

If more than 27, freeze variables outside 29 terms, leaving at most 116 inputs. Either an accepted word has weight at most three or at least 29 have weight four. The conditional error is at least $29p^4(1-112p)>27p^4$.

## Limits

ARGUED. Independent noise and binary degree are essential. This is a standalone combinatorial result. No underlying hardness assumption was tested.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. Independence fails for neighboring plaquette defects and a binary vote would ignore neutral continuous modes.

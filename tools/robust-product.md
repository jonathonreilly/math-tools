---
name: Joint Taylor truncation for products of nearly Boolean values
does: Amplify a uniform error on many approximate indicators to exponential accuracy with linear total degree.
use_when: Individual factors may overshoot zero or one and separate high-degree rounding would be too expensive.
kind: algebraic
field: Approximation theory and circuit complexity
status: proved
checked: CHECKED by Codex by summing the scalar generating series, counting weak compositions and bounding coefficient norms.
source: [139 · robust polynomial lemma](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/degree.tex#L50-L62)
found: 2026-12-22
---

## Statement

**PROVED.** For integer $q\ge1$ there is an integer polynomial $P$ in $q$ real variables of degree at most $3q$ and coefficients of absolute value at most $2^{6q}$. For any $\phi\in\{0,1\}^q$, $0\le\epsilon\le1/32$, $|y_i-\phi_i|\le\epsilon$,
$$
|P(y)-\prod_i\phi_i|\le(64\epsilon)^q.
$$
Use $p_0(z)=z$, $p_j(z)=\binom{2j-1}j(2z-1)(z-z^2)^j$ for $j\ge1$, and
$P(y)=\sum_{\sum j_i<q}\prod_i p_{j_i}(y_i)$, with nonnegative indices.

## Why it works

**CHECKED.** The central binomial series at $z-z^2$ gives $\sum_{j\ge0}p_j(z)=(1+\operatorname{sign}(2z-1))/2$ near either endpoint. Absolute convergence follows from $|z-z^2|\le2\epsilon$. The terms have magnitude at most $2(8\epsilon)^j$. Total order $j$ has at most $2^{j+q-1}$ compositions. The discarded tail is at most $2^{2q-1}(16\epsilon)^q/(1-16\epsilon)$. Truncation is across **all** factors. Every retained product has degree at most $q+2(q-1)$. The coefficient one-norm of $p_j$ is at most $16^j$ (for $j\ge1$ use $3\binom{2j-1}j2^j$), and there are fewer than $4^q$ retained terms.

## Limits

The quoted error decays only for $\epsilon<1/64$. It is uniform on the endpoint boxes, with no guarantee in between. A coefficient norm bound still permits large cancellation. Magnitudes of individual factors outside the boxes must be controlled separately before integrating.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Approximate the product of $q$ block acceptance indicators by one polynomial in smoothed outputs. The first veto is a transition region with appreciable mass or polynomial growth there. A product of smooth plaquette weights is not nearly Boolean. This may help a finite certificate with verified margins and a separate bound on exceptional events.

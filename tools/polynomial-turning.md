---
name: Simultaneous margins by optimizing a polynomial tilt
does: Charge selected disjoint batches of influential bits to the total polynomial degree and force margins on the rest.
use_when: Different affine tests have very different coefficient scales and a uniform input rarely clears every threshold.
kind: concentration
field: Threshold circuits
status: proved
checked: Codex by hand, checked the trigonometric bound, weight ratios and charge
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000147-parity-threshold-circuit-size/tex/proof.tex#L5-L107 (Turning lemmas and allocation)
found: 2026-12-22
---

## Statement

PROVED. On $\{0,1\}^n$ take a finite list of nonvanishing real affine forms $\ell_j$ (repeats allowed), positive batch sizes $r_j\le n$ and integer powers $u_j\ge7$. Assign each form either no bits or $r_j$ bits, disjoint across the list. For an active batch put $b_j=u_j\min |w_{ji}|/20$ over its coefficients, otherwise zero. Maximize
$$\log_2\sum_x W(x)-\sum_{\rm active}u_j,\qquad W=\prod_j(\ell_j^2+b_j^2)^{u_j}.$$
At most $6\sum_j u_j$ bits are assigned. Under probability proportional to $W$, each inactive form having $r_j$ unassigned coefficients of magnitude at least $a>0$ satisfies $\Pr(|\ell_j|\le u_ja/40)\le(2/5)^{u_j}$.

## Why it works

CHECKED. Activation bounds the expected new/old weight ratio by $2^{u_j}$, while the indicated small margin gives ratio at least $5^{u_j}$. Deactivation similarly gives $\Pr(|\ell_j|>2b_j)\le(5/8)^{u_j}$. Zero-minimum batches cannot be active.

For each form take the realified vector of $z^{u-l}\bar z^l/\sqrt{u+1}$, $0\le l\le u$, $z=\ell+ib$. Tensor them. Its squared length is $W$. For a selected bit, when $|\ell|\le2b$ a flip moves $\ell$ by $\delta\ge20b/u$. The argument change $\theta$ has $1/|\sin\theta|\le5b/\delta+\sqrt5\le(u+1)/2$. The vector cosine is $\sin((u+1)\theta)/((u+1)\sin\theta)$, of modulus at most half. Tensor cosines multiply. Each assigned bit therefore contributes at least $(8/9)(3/4)$ in mean squared sine. The sum is at most $4\sum u_j$ by bounding distance to the new line by vector difference and applying Boolean Parseval.

## Limits

Existential optimization. Nonvanishing matters for the ratios. I did not check the final circuit constants. A scalar phase alone could wrap around.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed for a direct link-sign application. Under the degree tilt the test is cheap, but generally this law is far from the Wilson conditional distribution. Reject if comparing them costs a factor per link.
- Hypercube slicing (2026-12-22) — ARGUED, open. Allocate scales by coefficient rank to seek a large face missed by all cutting hyperplanes.

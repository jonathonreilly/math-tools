---
name: Absorbing Gaussian input noise by reserving seed covariance
does: Replace an exact center by a noisy center without changing an equivariant procedure’s output law.
use_when: A deterministic translation of all random seeds preserves the physical query transcript.
kind: comparison
field: Randomized algorithms
status: proved
checked: Codex checked the exact covariance and the maximal variance allowed by this construction.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Subpolynomial-query-complexity-for-well-conditioned-log-concave-sampling-September-26-2026/article.pdf §7, absorbing a Gaussian center displacement
found: 2026-12-26
---

## Statement

PROVED. Fix $r>0$. A measurable deterministic oracle procedure $Q(x,z)$, $x\in\mathbb R^d$, $z\in(\mathbb R^d)^m$, has unchanged output and queries under $(x,z)\mapsto(x+\Delta,z+v\otimes\Delta/r)$ for all inputs and some fixed $v\in\mathbb R^m$. For $\|v\|\le D$, $D>0$, take $\sigma=r/(2D)$ and $P=(I-\sigma^2vv^T/r^2)^{1/2}$. For independent standard Gaussian $Z$ and independent standard Gaussian slots $G$ independent of $Z$, and deterministic $x$,
$$Q(x+\sigma Z,(P\otimes I_d)G)\ \overset{d}= Q(x,G).$$

## Why it works

CHECKED. Shift back to $x$. The resulting seeds are $PG-(\sigma/r)v\otimes Z$, with slot covariance $PP^T+(\sigma/r)^2vv^T=I$. This gives equality for the entire query transcript. Without the reserve, the extra variance survives.

## Limits

CHECKED. The law identity works up to $\sigma\|v\|\le r$. Beyond that no independent Gaussian reserve of this form has positive semidefinite covariance. At the paper's smaller value the smallest singular value is at least $\sqrt3/2$. Conditioning on the realized displacement invalidates the marginal argument. Nested routines require their own pathwise identities, which I did not audit.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Additive Gaussian translations hold in a linearized model, but composing two noncommuting group increments introduces an order-dependent commutator. Test equality of the physical queries after swapping increments.

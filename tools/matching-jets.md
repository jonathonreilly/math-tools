---
name: Stabilizing a matching determinant with local jet cutoffs
does: Extract mixed logarithmic variations of a constrained gluing determinant without choosing a common infinite determinant.
use_when: Independent nilpotent perturbations are supported on separate disks and the zero-mode frames vary.
kind: algebraic
field: Determinants in supergeometry
status: proved
checked: Codex checked stabilization and row replacement, assuming the geometric exactness and local frame factorization
source: https://arxiv.org/pdf/2612.35607v1 §4, Lemma 9, equations (7)–(9), PDF pp. 21–24
found: 2026-12-26
---

## Statement

PROVED (finite determinant step). Work over $\bigwedge_{\mathbb C}(\theta_1,\ldots,\theta_n)$ at fixed even parameters. At disjoint marked disks let $\Lambda_i$ denote regular Taylor lattices in split bundle frames, and $g_i=1+\theta_i D_i$ parity-preserving gluing with bounded pole-order increase in both directions, depending only on its own parameter. Take positive $d,N$ with $z_i^N\Lambda_i\subseteq g_i\Lambda_i\subseteq z_i^{-d}\Lambda_i$. Assume the exterior positive twist by $d$ at the centres has vanishing $H^1$, so new principal parts lift, and the evaluation on each interior lattice is a graph over regular jets. Match exterior sections with those interior jets by their difference in $\bigoplus_i z_i^{-d}\Lambda_i/z_i^N\Lambda_i$.

Use fixed ordered bases on the split exterior and boundary and single-disk lifts inside. Add fixed compatible columns for missing image directions and rows $Y$ for kernel modes so the augmented map $\widehat D_Y$ is square with invertible reduction. When increasing cutoffs extends these conditions by the natural matching of new jets, mixed coefficients $[\theta_I]\log\operatorname{Ber}\widehat D_Y$, $|I|\ge2$, are unchanged. For the surjective map $D$ before adding the kernel rows, any replacement $Y'$ of the same parity order with unit restriction gives
\[
 \operatorname{Ber}\widehat D_{Y'}/\operatorname{Ber}\widehat D_Y
 =\operatorname{Ber}((Y'|_{\ker D})(Y|_{\ker D})^{-1}).
\]

## Why it works

CHECKED. Use a splitting into kernel and a complement mapping isomorphically onto the range. In triangular form all nonkernel blocks cancel in the quotient. Larger pole allowance adds matched principal parts by the exact sequence of the exterior twist. Larger Taylor bound adds matching tails with minus identity. These acyclic blocks have constant ordered determinant. Products of individual-disk frame units contribute no mixed log coefficients. Normalize by the body before taking the nilpotent logarithm.

PROVED application. For the source's split exterior and simple-pole odd Schiffer gluings, augment primitives with $g$ ordinary B-jump columns and fix the additive constant and $r$ fermionic A-periods, giving $\widehat D_0$. Fix cotangent modes by independent evaluation rows. In the specified endpoint frames mixed log coefficients of the measure are those of $\log\operatorname{Ber}\widehat D_Y-5\log\operatorname{Ber}\widehat D_0$.

## Limits

A frame depending on several disks can carry its own mixed term. The identification with a physical measure additionally uses the determinant-line comparisons and ordinary Ward identity. I did not check their global normalization or sewing.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested for a mixed derivative of two separated finite-rank boundary insertions. If eliminating bulk modes leaves a Schur complement depending on both insertions, its determinant must be retained. There is no known acyclic-tail identification here.

---
name: Recognizing a transported skyscraper on one invariant open
does: Recover an object fixed up to shift and remove the shift without globally bounded cohomology.
use_when: An equivalence preserves a one-point spectral component but its normalization under an automorphism is unknown.
kind: rigidity
field: Derived categories and geometric Langlands
status: proved
checked: CHECKED by Codex for the negative self-map and the shift test on a bounded restriction.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Frobenius-Structures-on-Tame-Hecke-Eigensheaves-October-5-2026/tame-hecke-frobenius.pdf §3, skyscraper recognition and uniqueness of the eigenstructure
found: 2026-12-26
---

## Statement

**PROVED.** For a commutative local $E$-algebra $R$ with residue field $E$, a nonzero bounded complex $P$ with finite-length cohomology, scalar endomorphisms in $D(R)$ and $\operatorname{Hom}(P,P[j])=0$ for $j<0$ is $E[r]$ for some integer $r$.

Suppose a fully faithful exact identification sends $D$ to $E$ and $f^*D$ to such a $P$. If on one $f$-invariant open $D$ has bounded nonzero cohomology and transport is t-exact and conservative there, then $f^*D\simeq D$.

## Why it works

**CHECKED.** If $a<b$ are the extreme nonzero cohomological degrees, send $H^b$ onto the residue field and then into the socle of $H^a$. Project from $P$ onto the top cohomology shifted by $-b$, use this map, then include into $P[a-b]$. In degree $b$ this is the chosen nonzero map. Thus only one module remains. Each element of the maximal ideal acts by a nilpotent scalar, hence by zero. Scalar endomorphisms force dimension one. On the invariant open the finite nonempty set of degrees equals its translate by $-r$, so $r=0$.

**PROVED application.** An invariant polarization gives bounded opens by global generation and vanishing of first cohomology after twisting. To control eigenmaps separately, compare their ratios on the lisse factors. Tensor compatibility and dense monodromy leave only the dual center, trivial for the source’s projective linear group.

## Limits

An isomorphism of objects does not determine a normalization or a continuous profinite action. The paper obtains a Weil structure after allowing a power. The categorical equivalence, transport of its component and Hom comparison are not checked here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Scalar commutant and finite diagnostic data do not isolate zero in an infinite-dimensional energy spectrum.
- Arithmetic geometric Langlands (2026-12-26) — ARGUED, open for nonfree parameters. Check whether distinct simple modules on the residual gerbe can have zero Hom before using the top-to-socle argument.

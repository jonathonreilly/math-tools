---
name: Detecting nonsplit extensions by a restriction that splits
does: Force a nonzero central action concentrated in a single label using adjunction and a two-dimensional Hom space.
use_when: Exact lowering functors simplify a simple object and central coefficients distinguish the labels.
kind: rigidity
field: Cyclotomic quiver Hecke algebras
status: proved
checked: CHECKED by Codex for the adjunction argument and the support contradiction
source: https://arxiv.org/pdf/2612.41395 · §3 Proposition 3.4 and Corollary 3.5, §4 Proposition 4.5 and main proof, pp. 11–15
found: 2026-12-26
---

## Statement

**PROVED** in the paper's module categories. **CHECKED** reusable criterion. In finite-dimensional module categories over a field let $0\to D\to M\xrightarrow{\pi} D\to0$ be nonsplit with $D$ simple. Let $E_i$ be exact with left adjoint $F_i$, $L=E_iD$ simple with scalar endomorphisms and $P=F_iL$. Assume $E_iP$ semisimple, $\operatorname{End}P$ generated as an algebra by actions of central elements in family $i$, and all other indexed central families act scalarly on $P$. If the sequence splits after $E_i$, at least one element of family $i$ acts nonscalarly on $M$ and all other families act scalarly. At most one index satisfying these conditions can split the extension.

## Why it works

**CHECKED.** A section of $E_i\pi$ gives $f:P\to M$ by adjunction with $\pi f$ onto. A proper image would intersect the simple kernel trivially and split $\pi$. Thus $f$ is onto. Exactness and semisimplicity split $E_if$, so composition with $f$ maps $\operatorname{End}P$ onto $\operatorname{Hom}(P,M)\simeq\operatorname{Hom}(L,L\oplus L)$ of dimension two. Scalar action on $M$ of all generators would put the image in the line spanned by $f$. The other families descend as scalars.

**PROVED** further step for affine type A with $e\ge3$ and positive level with every simple coroot pairing of the dominant weight at most one. Choose a counterexample minimal in block defect, then height. All maximal restrictions split. A single nonzero coefficient of the central polynomial is then forced. At an adjacent empty lowering direction $j$, the bubble series has form $u^t I+c u^{t-d}\nu$ with $c\nu\ne0$, $\nu^2=0$. Polynomiality forces $d\le t$, and reflection copies this coefficient to $j$ while preserving the old one. Thus the old lowering direction can no longer split. Crystal identities make that restriction lower defect strictly.

## Limits

Use ungraded adjunction after absorbing shifts. $E_i$ here is the chosen maximal divided power in the application. Without semisimplicity or the endomorphism generation hypothesis the dimension count can fail. I did not rebuild the cited categorification results or independently check the full crystal case analysis.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. Compact group representations already split unitarily, without giving a quantitative spectral gap.
- **ARGUED · Self-extensions for other Kac–Moody types (2026-12-26), untested.** Check whether the neighbor coefficient vanishes in the ground field when a multiple edge replaces the simple edge.

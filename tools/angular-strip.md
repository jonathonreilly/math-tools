---
name: Equal-sign Fourier projection of a fresh strip
does: Eliminates the mixed energy term exactly by routing all nonconstant strip frequencies to opposite signs.
use_when: Two filtrations reveal a new independent circle variable each and their last active frequencies determine a projection.
kind: bound
field: Harmonic analysis
status: proved
checked: Codex · Checked the local projection and energy identity. The planar transference and claimed contradiction with a published lower bound were not verified.
source: https://arxiv.org/abs/2612.39782 §14 Proposition 14.1 equations (14.5)–(14.14), §§15 and 22.5 for context
found: 2026-12-26
---

## Statement

**PROVED.** On a product of two finite ordered lists of independent uniform circle variables let $D$ average out the current and later positions in both lists, $L$ only the later positions. Write $s,t$ for the two current coordinates. Let $P$ retain characters with both last nonzero frequencies positive, or both negative, fixing one choice and dropping characters missing either frequency. For $0\le p\le1$ put $W=1_{[0,p)}(s-t\bmod1)$. For $Dh=h\in L^2$,
\[
 P(Wh)=pPh,\qquad \|Wh\|_2^2=p\|h\|_2^2 .
\]
For $Pf=f$ and a prefix indicator $Dm=m$, writing $d=(L-D)f$ gives
\[
 \|mWLf\|_2^2=p\|mDf\|_2^2+\|mWd\|_2^2 .
\]

## Why it works

**CHECKED.** Every nonconstant strip mode inserts $(j,-j)$ in fresh positions and there are no later frequencies. Independence lets the Fourier series converge after multiplication by $h$ in $L^2$. The cross term reduces by idempotence to $\langle WmDf,d\rangle$. Since $Pd=d$, project the first entry. It becomes $pP(mDf)$ in the range of $D$, orthogonal to $d$. In a tree with $q$ children and $qp=1$ the inherited energies sum to the parent energy exactly.

## Limits

If either frequency list has already revealed a later nonzero entry the projection test can fail. The whole-tree embedding also pays for intervening variables. A bound on a single input does not settle the operator-norm claim.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed for naive neutral projection.** A common torus rotation retains precisely pairs $(j,-j)$ of total charge zero. Already the first off-diagonal strip harmonic survives, reversing the intended cancellation.
- Bidisc Nehari and product BMO commutator estimates — **ARGUED, audit needed.** Check the passage to arbitrary planar inputs and uniform control of newly introduced frequency blocks before drawing conclusions about the claimed counterexample.

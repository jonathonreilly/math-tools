---
name: An existential test excluding odd poles
does: Accept all integers while forcing every nonexceptional denominator exponent of a rational witness to be even.
use_when: Integrality is unavailable but one parity of a valuation suffices to select a place.
kind: logic
field: Diophantine definability
status: proved
checked: Codex checked local soundness and the last matrix enlargement. Integer completeness depends on the cited arithmetic inputs.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf §2 pole-parity proposition and §3, two-curve formula, simultaneous matrices and completion
found: 2026-12-26
---

## Statement

**PROVED** Choose finite lists \(M\subset\mathbb Q^\times\) meeting all joint square classes at \(\infty,2,3\), and for each \(m\in M\) a finite list \(D_m\) meeting all joint square classes at \(\infty,2,3\) and primes supporting \(m\). Such lists exist by weak approximation. Exclude \(S\) consisting of 2, 3 and primes supporting any list member. Accept \(b=0\). Otherwise ask for \(m\in M,\ d_0\in D_m,\ t,e\in\mathbb Q\) with
\[
 d=d_0 b,\quad B=mb,\quad U=b(1-dt^2)/(1+dt^2),\quad H=B(B-U^2),
 \qquad (1+dt^2)eH\ne0,
\]
and a rational affine point with \(x\in B\mathbb Q^{\times2}\) on each \(y^2=x(x-l)(x+3l)\) for \(l=e,eH\). This positive existential ring test accepts every integer. For any accepted rational and \(q\notin S\), a negative \(v_q(b)\) must be even.

## Why it works

**CHECKED** At an odd negative order \(k\), \(dt^2\) never has order zero, so \(v(U)=k,\ v(H)=3k\). One twist parameter has even order \(2a\). Rescale \(x,y,l\) by dividing by \(q^{2a},q^{3a},q^{2a}\). With unit parameter, a negative order of \(x\) occurs three times in the product, a positive one only once. Either must be even, contradicting the required class.

**PROVED** For completeness normalize \(B\) positive, square at 2 and in the nonsquare unit class at 3, and \(d\) positive and square at primes in \(S(m)=\{2,3\}\cup\operatorname{Supp}(m)\). Approximate \(dt^2=1\) there and at infinity, and take \(t\) small at other primes of \(d_0\). The squarefree parts of \(B,H\) are then locally square on each other's supports. The paper uses auxiliary primes to make two descent matrices work simultaneously. Deleting one distinguished row and column allows each new diagonal bit to vary independently. The coefficient of their full product is the already invertible old minor, so a Boolean assignment works. **CITED** The pointwise 2-converse of the companion supplies finiteness of the Tate–Shafarevich group after bounding full Selmer corank by one. Alternating duality then forces its 2-torsion dimension to be even.

## Limits

Even poles are allowed. Square-class normalization selects witnesses for completeness only. Do not impose these normalizations as extra tests. I did not independently prove the descent criterion, the companion theorem or the global pairing input. Soundness alone uses none of them.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. This parity is a valuation condition with no identified analogue in real Wilson weights.
- **ARGUED** Existential definability of \(\mathbb Z\) in \(\mathbb Q\) (2026-12-26), open as a filter. Test any proposed strengthening on large even powers in the denominator before seeking a definition.

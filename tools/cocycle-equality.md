---
name: Periodicity from a sharp cocycle count
does: Turns a minimal count of shifts into an invertible cup product and detects a missing factor of p.
use_when: A central order-p kernel acts trivially and the extension class lifts to a larger coefficient module.
kind: rigidity
field: Finite group theory
status: proved
checked: CHECKED by hand here, orbit-module injection, factor set and strictness argument
source: https://arxiv.org/pdf/2612.41408v1 §3.2–3.3, Proposition 3.3 and Lemma 3.6, pp. 4–6
found: 2026-12-26
---

## Statement

PROVED. Let \(\Gamma\) be a finite \(p\)-group, \(U=\langle u\rangle\) central of order \(p\), \(W=\Gamma/U\), and \(V\) a finite dimensional \(\mathbf F_p W\)-module inflated to \(\Gamma\). Then \(|Z^1(\Gamma,V)|\ge|V|\). Equality makes cup product with the restricted extension class \(\beta\in H^2(W,\mathbf F_p)\) an isomorphism \(\widehat H^i(Y,V)\to\widehat H^{i+2}(Y,V)\) for every \(Y\le W\) and every integer \(i\).

In particular, if \(0\to V\to B\to\mathbf F_p\to0\) is exact, \(B^W\subset V\), and \(\beta\) lifts to \(H^2(W,B)\), then there are at least \(p|V|\) cocycles.

## Why it works

CHECKED. Form \(C\) of normalized maps with \(f(tu)=f(t)+tf(u)\). Use \((x*f)(t)=f(tx)-tf(x)\). Then \(U\) acts trivially, \(C^W=Z^1\), and free choices on coset representatives and at \(u\) give dimension \(|W|\dim V\). Extend a basis of the dual of \(C^W\) to linear forms on \(C\). Recording each form on every translate embeds \(C\) in \(\dim C^W\) regular modules. Indeed a nonzero invariant kernel would have a nonzero fixed vector by orbit counting. Thus equality means free.

Evaluation at \(u\) closes the exact sequence
\(0\to V\to\mathrm{Map}(W,V)\to C\to V\to0\)
with first map \(v\mapsto(t\mapsto tv)\) and middle map \(g(t)-tg(1)\) inflated. This is the scalar sequence tensored by \(V\) using \(f(t)tv\). For a section with factor set \(b\), the two coboundaries give \(b(aw,z)-b(a,wz)+b(a,w)=b(w,z)\). CITED Tate dimension shifting therefore identifies cup product up to sign, invertible since both middle modules restrict to free modules. For strictness, \(0\ne\delta(1)\) but \(\delta(1)\cup\beta=\pm\delta(\beta)=0\). Counts are powers of \(p\).

## Limits

The count concerns cocycles before quotient by coboundaries. Freeness uses the modular p-group hypothesis. I did not check the subsequent tower case analysis.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. The Wilson measure has no identified finite module with a sharp cocycle count.
- Noninner automorphisms of order p (2026-12-26) — ARGUED, untested. Compare shifts against the inner ones fixing the same subgroup. Equality is useful only if the inner count already exhausts the lower bound.

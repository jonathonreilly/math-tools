---
name: Detection on sparse degree-one Frobenius sets
does: Determines additive local-field-valued characters on a number field from sparse Frobenius data.
use_when: The matching primes have no density estimate or agreement holds only after choosing one of finitely many conjugations.
kind: rigidity
field: Anabelian geometry
status: proved
checked: Codex checked the disjoint ideal supports, determinant exponents and descent to a cyclic fixed field by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Open-Homomorphisms-of-Global-Solvably-Closed-Galois-Groups-October-5-2026/open-homomorphisms-solvably-closed-galois-groups.pdf §3.1–3.2, logarithm rank and Frobenius detection, §6
found: 2026-12-26
---

## Statement

**PROVED** with a **CHECKED** finite threshold read from the proof. For a number field $M$ of degree $n$, prime $\ell$, let $x:G_M\to(\mathbb Q_\ell,+)$ be a continuous homomorphism on the absolute Galois group. It is unramified at finite $v\nmid\ell$. If $x(\mathrm{Fr}_v)=0$ at more than $n(n-1)$ primes of absolute residue degree one over **distinct** rational primes away from $\ell$ unramified in a Galois closure, then $x=0$. Thus any infinite degree-one set suffices.

If $M/\mathbb Q$ is Galois and infinitely many zeros lie over unramified primes with the same Frobenius element $\delta$ at $v$, the average of $x$ under conjugation by $\langle\delta\rangle$ vanishes. For general $M$, nonzero corestriction to $\mathbb Q$ implies only finitely many zeros of any degree.

## Why it works

**CITED** class field theory gives a linear form on $M\otimes\mathbb Q_\ell$ killing global unit logarithms. For $(b_i)=v_i^{h_i}$ it takes $\log b_i$ to $-h_i x(\mathrm{Fr}_{v_i})$. Degree one puts the decomposition group inside the subgroup fixing $M$. The $n$ translates of each ideal in the closure therefore have disjoint supports, as do different rows. Any nontrivial integer combination of the rows multiplicatively gives a point with independent coordinates modulo torsion.

**PROVED** rank argument. For $m>n(n-1)$ rows evaluate all monomials of coordinate degrees $\le D$ on products with row exponents in $[0,nS]$, $(S+1)^m>(nD)^n$, $S=O(D^{n/m})$. A vanishing polynomial forces a dimension plateau among the common zero sets of its translates through grids $[0,jS]^m$, $0\le j\le n$. A maximal component then has $(S+1)^m$ distinct translates in the previous set by cyclic density, exceeding Bézout. A nonzero integral minor of order $A=(D+1)^n$ follows. At log rank $0<r<n$, after fixed powering, analytic expansion in $r$ variables needs $A$ distinct monomials. Its local log norm is $\le-cA^{1+1/r}$ against archimedean cost $O(ADS+A\log A)$, impossible since $n/r>1+n/m$. Rank zero would give torsion.

Average and descend by corestriction to $M^{\langle\delta\rangle}$ where the primes have degree one. For the last assertion lift to a Galois closure, fix one Frobenius on an infinite subset, then average over the full group.

## Limits

At higher degree only the cyclic average is detected. No Leopoldt assumption enters. Class field theory and the full open-map theorem were not independently checked.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No use seen. Wilson traces have neither this additive character law nor disjoint arithmetic supports.
- Leopoldt conjecture (2026-12-26) — **ARGUED, untested.** This bounds witnesses for separating a proposed extra character. The test fails as a proof of nonexistence without a reason for that character to vanish at the selected primes.


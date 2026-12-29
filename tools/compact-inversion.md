---
name: Reversing unipotent boundary monodromy inside a compact group
does: Choose a ramification degree so the inverse boundary identification centralizes Frobenius and lies in a fixed compact open subgroup.
use_when: A nilpotent logarithm is one Jordan block and a scaling element must remain untouched.
kind: construction
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex by constructing the eigenchain, verifying the sign and locating the use of regularity.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Frobenius-Structures-on-Tame-Hecke-Eigensheaves-October-5-2026/tame-hecke-frobenius.pdf §4, compact inversion in the auxiliary gluing construction
found: 2026-12-26
---

## Statement

**PROVED.** Let $L$ be a finite extension of $\mathbb Q_\ell$, $N\in\mathfrak{pgl}_n(L)$ regular nilpotent, $A\in H_0\subset\mathrm{PGL}_n(L)$ with $H_0$ a compact subgroup, and $\operatorname{Ad}(A)N=qN$ for an integer $q>1$. After finite coefficient extension there are a compact open subgroup $J\supset H_0$, an integer $e>1$ prime to $\ell$ and $P\in J$ centralizing $A$ such that
$$P\exp(-eaN)P^{-1}=\exp(aN)$$
for every scalar $a$ in the extended field. One can fix $J$ before choosing $e$.

## Why it works

**CHECKED.** Use the traceless representative of $N$ and lift $A$ to a matrix. Its eigenvalues on the one-dimensional Jordan filtration quotients form a progression of ratio $q$ in chain order. They are distinct. Choose an eigenvector $v$ generating the chain. On $N^iv$ let $c(z)$ act by $z^i$. Then $c$ commutes with $A$ and scales $N$ by $z$. In a faithful closed matrix embedding, a compact group stabilizes a lattice. Its stabilizer pulls back to a compact open $J$. Choose $e\equiv-1\bmod\ell^h$ for large $h$, so $-1/e$ is near one. The element $P=c(-1/e)$ multiplies $-eN$ by precisely the required factor. The geometric cover uses $w^e=t$ at the puncture.

## Limits

Regularity supplies the one-dimensional quotients. Multiple chains may have overlapping eigenvalues, so this diagonalization proof would need another argument. No effective upper bound on the cover degree follows. The tower lifting and Weil comparisons were not verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. A compact real adjoint action preserves a positive invariant norm and cannot scale a nonzero vector by $q>1$.
- Arithmetic geometric Langlands with tame level (2026-12-26) — ARGUED, open for more general boundary data. Look for a scaling cocharacter in the Frobenius centralizer before choosing the cover.

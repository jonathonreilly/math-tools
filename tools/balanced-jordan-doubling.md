---
name: Simultaneous primal and dual bounds by doubling Jordan chains
does: Splits a doubled nilpotent space into two equal colours with off-diagonal action and optimal filtered intersection sizes on both sides.
use_when: Top and socle constraints must hold at once and the two choices of basis are coupled by duality.
kind: construction
field: Linear algebra and preprojective modules
status: proved
checked: Codex by hand, nested matching, centralizer lifting, dual action and four simultaneous open conditions
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tensor-Saturation-for-Even-Spin-Groups-September-24-2026/Tensor-Saturation-for-Even-Spin-Groups-September-24-2026.pdf §§6.2–6.4, threshold bounds, filtered intersection, centralizer and doubling
found: 2026-12-22
---

## Statement

**PROVED (linear algebra inside the zero-tail construction).** Let \(t\) be nilpotent on finite-dimensional complex \(V\), \(A\subseteq\ker t^*\subseteq V^*,\ B\subseteq\ker t\), where star denotes the algebraic dual. Write
\[
 F_b(t)=\ker t\cap\operatorname{im}t^{b-1},\quad
 q_b=\dim F_b(t),\quad a_b=\dim(A\cap F_b(t^*)),\quad c_b=\dim(B\cap F_b(t)),\quad b\ge1.
\]
On \(V\oplus V=W_+\oplus W_-\) there is a splitting with each dimension \(\dim V\), \(t\oplus t\) sending either colour into the other, such that for **both** signs
\[
 \dim((A\oplus A)\cap W_\pm^*)=\max_{b\ge1}(2a_b-q_b)_+,\qquad
 \dim((B\oplus B)\cap W_\pm)=\max_{b\ge1}(2c_b-q_b)_+ .
\]
Here \(W_\pm^*\) annihilates the opposite colour and \(x_+=\max(0,x)\). Thus bounds \(a_b\le L+q_b/2,\ c_b\le M+q_b/2\) at every threshold give simultaneous bounds \(2L,2M\).

## Why it works

**CHECKED.** Colour each Jordan chain alternately and its duplicate oppositely. At every level there are \(q_b\) bottom vectors per colour and the same count of dual top vectors. Move the splitting by one automorphism commuting with the doubled operator. For any nilpotent operator this centralizer acts on the kernel as the full stabilizer of its descending filtration. A map from length \(r\) to length \(s\) can move a bottom to a bottom precisely for \(r\le s\), by sending the generator to \(t^{s-r}\) times the target generator. A lift invertible on the kernel has zero kernel itself. Dualizing gives surjectivity separately on the dual filtration.

**PROVED.** In any finite descending flag \(H=F_1\supseteq\cdots\supseteq F_{n+1}=0\), two subspaces with intersection profiles \(u_b,v_b\) have generic intersection dimension \(\max_b(u_b+v_b-\dim F_b)_+\) under the flag stabilizer. Use adapted bases with \(u_b-u_{b+1}\) and \(v_b-v_{b+1}\) columns supported in \(F_b\). Match deepest first to distinct coordinates. Nested supports leave exactly that deficiency. A matched minor is a nonzero polynomial and the stabilizer is transitive on each profile. 

**CHECKED.** Each of the four optimal ranks therefore holds on a nonempty Zariski open set of the commuting group. Their intersection is nonempty because that group is the determinant-nonzero open in the linear space of commuting maps. This avoids prescribing incompatible primal and dual changes of basis.

## Limits

**PROVED.** For \(t=uv\) with \(u:H\to V,\ v:V\to H\), take \(A=\operatorname{Ann}(\operatorname{im}u), B=\ker v\). Project doubled \(u\) into each colour and restrict doubled \(v\) to it. Each return on a colour vanishes, while the sum of returns on \(H\oplus H\) is unchanged from the doubled chain. **CHECKED.** The proof relies on complex genericity and doubles the space. It gives neither an undoubled decomposition nor conditioning bounds. I did not check the full semicanonical-basis input used to infer representation occurrence.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, no direct use).** A nonzero positive self-adjoint transfer operator is never nilpotent. A nilpotent raising operator inside a representation does not describe transfer eigenvalues. This is useful only for auxiliary algebraic constraints.
- **ARGUED • Tensor saturation (2026-12-22, structural use).** Try analogous cuts of a simply laced diagram with a fork. Determine whether the proposed replacement gives balanced profiles at every threshold and whether a separate step removes doubling.

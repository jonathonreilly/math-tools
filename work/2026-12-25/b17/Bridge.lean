import Std

/- Cleared-denominator finite identities used for the SU(2) bridge comparison.
   Characters, angular integration and operator implications are not assumed here. -/
namespace Bridge

theorem swap (u v w : Int) :
    2*(u-v)^2 + 2*(u-w)^2 + (v-w)^2 + (2*u+v+w)^2 =
      8*u^2+4*v^2+4*w^2 := by grind

/-- c/n represents the absolute cosine, the pair modulus is 2c/n. -/
theorem pair (n c : Int) : 2*n*c ≤ 2*n^2 - (n^2-c^2) := by
  have h : 0 ≤ (n-c)*(n-c) := by
    cases Int.le_total 0 (n-c) with
    | inl hs => exact Int.mul_nonneg hs hs
    | inr hs => exact Int.mul_nonneg_of_nonpos_of_nonpos hs hs
  have he : 2*n^2 - (n^2-c^2) = 2*n*c + (n-c)*(n-c) := by grind
  omega

/-- u/n represents the squared sine. -/
theorem triple (n u : Int) (hu : 0 ≤ u) (hb : u ≤ n) :
    -(3*n-2*u) ≤ 3*n-4*u ∧ 3*n-4*u ≤ 3*n-2*u := by omega

/-- v/n is the product of the squared sines of the moving angles. -/
theorem angular (n v : Int) (hv : 0 ≤ v) (hb : v ≤ n) :
    8*v*n ≤ 4*(10*v*n-8*v*v) := by
  have h := Int.mul_nonneg hv (show 0 ≤ n-v by omega)
  have he : 4*(10*v*n-8*v*v) = 8*v*n + 32*(v*(n-v)) := by grind
  omega

/-- a/n is 1-2 delta. The tensor inequality is p(x)p(y) ≤ p(xy)
    after dividing x and y by n, with p(t) = (a/n+t)/2. -/
theorem tensor (n a x y : Int) (ha : 0 ≤ a) (han : a ≤ n)
    (hx : 0 ≤ x) (hxn : x ≤ n) (hy : 0 ≤ y) (hyn : y ≤ n) :
    (a+x)*(a+y) ≤ 2*(n*a + x*y) := by
  have h := Int.mul_nonneg ha (show 0 ≤ n-a by omega)
  by_cases hxy : x+y ≤ n
  · have h1 := Int.mul_nonneg ha (show 0 ≤ n-x-y by omega)
    have h2 := Int.mul_nonneg hx hy
    have he : 2*(n*a+x*y) =
        (a+x)*(a+y) + a*(n-a) + a*(n-x-y) + x*y := by grind
    omega
  · have h1 := Int.mul_nonneg (show 0 ≤ n-a by omega) (show 0 ≤ x+y-n by omega)
    have h2 := Int.mul_nonneg (show 0 ≤ n-x by omega) (show 0 ≤ n-y by omega)
    have he : 2*(n*a+x*y) =
        (a+x)*(a+y) + a*(n-a) + (n-a)*(x+y-n) + (n-x)*(n-y) := by grind
    omega

/-- For x/n in [31/32,1], the defect weight with delta = 1/1024
    is at least 1/2048. Here x/n denotes a squared spectral value. -/
theorem slow (n x : Int) (hn : 0 < n) (hu : x ≤ n) (hl : 31*n ≤ 32*x) :
    1024*(n-x)^2 ≤ n*(n+x) := by
  have h := Int.mul_nonneg (show 0 ≤ n-32*(n-x) by omega) (show 0 ≤ n+32*(n-x) by omega)
  have h1 := Int.mul_nonneg (show 0 ≤ n by omega) (show 0 ≤ x by omega)
  have he : n*(n+x) = 1024*(n-x)^2 + (n-32*(n-x))*(n+32*(n-x)) + n*x := by grind
  omega
end Bridge

#print axioms Bridge.swap
#print axioms Bridge.pair
#print axioms Bridge.triple
#print axioms Bridge.angular
#print axioms Bridge.tensor
#print axioms Bridge.slow

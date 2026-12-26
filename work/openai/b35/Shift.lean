import Init
namespace Scan

-- The two signs use the same parametrization, requiring no integer division.
theorem sharedForward (a b n c u v s : Int) (unit : s*s = 1)
    (ha : a*n = c*u+s) (hb : b*n = c*v+s) :
    ∃ k : Int, b-a = c*k ∧ v-u = k*n ∧ a*v-b*u = s*k := by
  refine ⟨s*(a*v-b*u), ?_, ?_, ?_⟩
  · calc
      b-a = s*(b*(a*n-c*u)-a*(b*n-c*v)) := by rw [ha, hb]; grind
      _ = c*(s*(a*v-b*u)) := by grind
  · calc
      v-u = s*(v*(a*n-c*u)-u*(b*n-c*v)) := by rw [ha, hb]; grind
      _ = s*(a*v-b*u)*n := by grind
  · rw [← Int.mul_assoc, unit, Int.one_mul]

-- Bezout coefficients r,t give the recovered integer n.
theorem sharedReverse (a b c k u v s r t : Int)
    (hc : b-a = c*k) (shift : a*v-b*u = s*k) (coprime : r*a+t*k = 1) :
    ∃ n : Int, a*n = c*u+s ∧ b*n = c*v+s ∧ v-u = k*n := by
  have h : a*(v-u) = k*(c*u+s) := by
    calc
      a*(v-u) = (a*v-b*u)+(b-a)*u := by grind
      _ = k*(c*u+s) := by rw [hc, shift]; grind
  let n := r*(c*u+s)+t*(v-u)
  have ha : a*n = c*u+s := by
    calc
      a*n = r*a*(c*u+s)+t*(a*(v-u)) := by unfold n; grind
      _ = (r*a+t*k)*(c*u+s) := by rw [h]; grind
      _ = c*u+s := by rw [coprime, Int.one_mul]
  have hk : v-u = k*n := by
    calc
      v-u = (r*a+t*k)*(v-u) := by rw [coprime, Int.one_mul]
      _ = r*(a*(v-u))+t*k*(v-u) := by grind
      _ = k*n := by rw [h]; unfold n; grind
  refine ⟨n, ha, ?_, hk⟩
  calc
    b*n = a*n+c*(k*n) := by rw [show b = a+c*k by grind]; grind
    _ = c*v+s := by rw [ha, ← hk]; grind

theorem lostDivisor : 2*(4:Int)-6*1 = 2 ∧ 6-2 = 2*(2:Int) ∧
    ¬∃ n : Int, 2*n = 2*1+1 := by omega

#print axioms sharedForward
#print axioms sharedReverse
#print axioms lostDivisor
end Scan

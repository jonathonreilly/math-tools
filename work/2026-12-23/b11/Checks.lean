import Std

-- One site of the repaired plateau, including the transition to flat rows.
theorem repair (u h lo hi l r d a : Int)
    (shape : lo + hi ≥ 2*h - 1) (mean : 4*u ≥ l+r+d+a)
    (left : l ≥ h-1) (right : r ≥ h) (down : d ≥ lo) (above : a ≥ hi-1) :
    u ≥ h := by omega

#print axioms repair

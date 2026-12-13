input ← ∾•FLines "d04.input"

colours ← "roygbv"

# Exclude Fill of ↑ ⥊ and `?`s and count number of colours
SameOrWild ← 1⊸≥∘≠∘⍷ ∊⟜colours⊸/
# Reshape on length, and look if columns are valid
Valid ← { ∧´ SameOrWild˘ ⍉ ↑‿𝕨 ⥊ 𝕩 }

# Go over valid lengths, and take the first valid one
Ks ← 1⊸+↕∘≠
MinK ← { ⊑ Valid⟜𝕩¨⊸/ (Ks 𝕩) }

•Show MinK input

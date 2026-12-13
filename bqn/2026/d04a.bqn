input ← •FLines "d04.input"

example1 ← "rgbrgbrgbr" # 3
example2 ← "?rv"        # 2
example3 ← "o??v???y"   # 5
example4 ← "??bg?v??"   # 4
example5 ← "??b?????"   # 1
example6 ← "???"        # 1

colours ← "roygbv"

# Exclude Fill of ↑ ⥊ and `?`s and count number of colours
SameOrWild ← 1⊸≥∘≠∘⍷ ∊⟜colours⊸/
# Reshape on length, and look if columns are valid
Valid ← { ∧´ SameOrWild˘ ⍉ ↑‿𝕨 ⥊ 𝕩 }

# Go over valid lengths, and take the first valid one
Ks ← 1⊸+↕∘≠
MinK ← { ⊑ Valid⟜𝕩¨⊸/ (Ks 𝕩) }

•Show MinK¨ example1‿example2‿example3‿example4‿example5‿example6 # 3‿2‿5‿4‿1‿1
•Show +´ MinK¨ input

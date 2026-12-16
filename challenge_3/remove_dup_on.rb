# Dado um array de números, retorne um novo array sem elementos repetidos.
# A ordem não precisa mudar (mas manter a ordem original é um bônus).
# Versão O(n)
# ----------------------------------------------------------------------

# TEST DATA
# array = [1, 2, 2, 3, 1] # → [1, 2, 3]
# array = [4, 4, 4, 4] #→ [4]
array = [3, 1, 2, 3, 1]
# ---------

# CODE HERE

# no_dups = {}
# array.each { |item| no_dups[item] = true unless no_dups[item] }

# OU

# array.uniq

# OU

no_dups = Set.new
array.each { |item| no_dups.add(item) }


# ---------

# OUTPUT
puts no_dups.keys
# ------
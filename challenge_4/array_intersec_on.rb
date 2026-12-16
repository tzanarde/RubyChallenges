# Dado dois arrays, retorne um novo array com os elementos que estão presentes em ambos.
# A ordem não precisa ser a mesma dos originais, mas os valores devem ser únicos.
# Versão O(n)
# ----------------------------------------------------------------------

# TEST DATA
array_a = [1, 2, 2, 3]
array_b = [2, 2, 3, 4, 1]
# ---------

# CODE HERE
set_a = Set.new(array_a)
set_intersec = Set.new
array_b.each { |item| set_intersec.add(item) if set_a.include?(item) }
# ---------

# OUTPUT
puts set_intersec.to_a
# ------
# Dado dois arrays, retorne um novo array com os elementos que estão presentes em ambos.
# A ordem não precisa ser a mesma dos originais, mas os valores devem ser únicos.
# Versão O(n)
# ----------------------------------------------------------------------

array1 = [1, 2, 3, 4]
array2 = [3, 4, 5, 6, 7]

array_intersec = Set.new(array1)

array2.each do |item|
  array_intersec << item
end

puts array_intersec
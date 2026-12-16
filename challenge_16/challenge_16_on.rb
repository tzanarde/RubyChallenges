# Dado um array de números inteiros, some apenas os números pares.
# Exemplo: [1, 2, 3, 4, 5, 6] → 12
# Versão O(n)
# ----------------------------------------------------------------------

array = [1,2,3,4,5,6]

puts array.select(&:even?).sum

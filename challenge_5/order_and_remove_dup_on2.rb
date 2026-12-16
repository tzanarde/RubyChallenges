# Dado um array de números inteiros (possivelmente com repetições e fora de ordem),
# retorne um novo array ordenado em ordem crescente, mas sem elementos duplicados.
# Versão O(n²)
# ----------------------------------------------------------------------

# TEST DATA
array = [5, 3, 2, 7, 1, 8, 4, 6] # → [1, 2, 3, 4, 5]
# ---------

# CODE HERE
array_tree = [Set.new(array).to_a]
target_branch = false
aux_array_tree = []
right = []
aux_array = []

while not target_branch do
  aux_array_tree = []
  array_tree.each do |item|
    aux_array_tree << item[0..((item.size/2) - 1)]
    aux_array_tree << item[(item.size/2)..(item.size - 1)]
  end
  array_tree = aux_array_tree
  target_branch = true if array_tree.first.size == 2
end

array_tree.map { |item| item.reverse! if item.first > item.last }

while array_tree.size > 1 do
  aux_array = []
  array_tree.each_with_index do |left, index|
    branch = []
    if left.size > 0
      right = array_tree[index + 1]
      while left.size > 0 && right.size > 0
        if left.first < right.first
          branch << left.shift
          branch << right.shift if left.size == 0
        else
          branch << right.shift
          branch << left.shift if right.size == 0
        end
      end
      aux_array << branch
    end
  end
  array_tree = aux_array
end
# ---------

# OUTPUT
puts array_tree.first.to_s
# ------


        # [[1, 2, 3, 4, 5, 6, 7, 8]]

       # [[1, 2, 3, 4], [5, 6, 7, 8]]

    # [[1, 2], [3, 4], [5, 6], [7, 8]]


# [[3, 5], [2, 7], [1, 8], [4, 6]]

# [2]

# [[3, 5], [7], [1, 8], [4, 6]]
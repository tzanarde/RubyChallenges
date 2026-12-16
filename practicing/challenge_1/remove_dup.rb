# Dado um array, remova duplicados sem perder a ordem original.

array = [1, 2, 1, 3, 2]

no_dup_array = Set.new

array.each do |item|
  no_dup_array.add(item)
end

puts no_dup_array.to_a
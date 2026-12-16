# Dado um array, retorne o elemento que mais se repete.

array = [1,2,2,3,3,3]

items_count = Hash.new(0)

array.each do |item|
  items_count[item] += 1
end

puts items_count.max_by { |key, _| key }.first
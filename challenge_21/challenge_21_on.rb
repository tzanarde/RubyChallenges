# Dada uma string compactada no formato letra + quantidade,
# retorne a string original “expandida”.
# Versão O(n)
# ----------------------------------------------------------------------

text = 'a3b2c1d3'
alpha_char = ''
final_text = ''

text.each_char do |char|
  next final_text << alpha_char * char.to_i if char =~/\d/
  next alpha_char = char
end

puts final_text
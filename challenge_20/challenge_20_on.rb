# Dada uma string, retorne uma versão compactada onde letras repetidas são substituídas por letra + quantidade.
# Exemplo: "aaabbcddd" → "a3b2cd3"
# Versão O(n)
# ----------------------------------------------------------------------

text = 'aaabbcddd'

last_char = ''
char_count = 0
final_text = ''

text.each_char do |char|
  if char == last_char || last_char == ''
    char_count += 1
  else
    final_text += "#{last_char}#{char_count}"
    char_count = 1
  end
  last_char = char
end
final_text += "#{last_char}#{char_count}"

puts final_text

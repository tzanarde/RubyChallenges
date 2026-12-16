# Dada uma frase, inverta a ordem das palavras, mantendo as palavras intactas.
# Ou seja, você não deve inverter as letras dentro das palavras, apenas a
# sequência delas.
# Versão O(n)
# ----------------------------------------------------------------------

# TEST DATA
text = 'programar em ruby é divertido'
# ---------

# CODE HERE
text_array = text.split(' ')
reverse_text = []

reverse_text = text_array.map.with_index do |_, index|
  text_array[text_array.size - index - 1]
end
# ---------

# OUTPUT
puts reverse_text.join(' ')
# ------


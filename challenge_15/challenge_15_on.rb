# Escreva um programa que imprime os números de 1 a 100.
# Mas:
# Para múltiplos de 3, imprima "Fizz".
# Para múltiplos de 5, imprima "Buzz".
# Para múltiplos de 3 e 5, imprima "FizzBuzz".
# Versão O(n)
# ----------------------------------------------------------------------

def multiple_of_3?(n)
  n % 3 == 0
end

def multiple_of_5?(n)
  n % 5 == 0
end

def multiple_of_3_and_5?(n)
  multiple_of_3?(n) && multiple_of_5?(n)
end

(1..100).each do |number|
  next puts 'FizzBuzz' if multiple_of_3_and_5?(number)
  next puts 'Fizz' if multiple_of_3?(number)
  next puts 'Buzz' if multiple_of_5?(number)
  puts number
end

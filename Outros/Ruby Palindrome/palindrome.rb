require 'json'
require 'stringio'
require 'pry'

def minSwapsRequired(s)
  return -1 unless possible_palindrome?(s)
  
  return 0 if palindrome?(s)
  
  minimal_steps_to_be_palindrome(s)
end

def minimal_steps_to_be_palindrome(s)
  # sugestão de outra forma: achar todos os palíndromos de uma string e ver em qual deles usou menos passos
    # gerar todas as combinações com a string passada
    # filtrar apenas os palíndromos
    # usar a funcionalidade atual ou outra melhorada para gerar cada um dos palíndromos filtrados e ir gravando a quantidade de passos para retornar aquele que fez em menos passos
  minimal_number_of_steps = 0
  while !palindrome?(s) do
    s.split("").each_with_index do |first_value, first_index|
      if !position_palindrome?(s, first_index) && odd?(binary_length(s)) && need_to_change_center?(s, s[center_position(s)])
        if s[center_position(s)] == s[first_index]
          aux = s[relative_position_index(s, first_index)]
          s[relative_position_index(s, first_index)] = s[center_position(s)]
          s[center_position(s)] = aux
        else
          aux = s[first_index]
          s[first_index] = s[center_position(s)]
          s[center_position(s)] = aux
        end
        minimal_number_of_steps = minimal_number_of_steps.next
        puts "STEP: After #{minimal_number_of_steps} step(s): #{s}"
      end
    end
    s.split("").each_with_index do |first_value, first_index|
      break if palindrome?(s)
      next if position_palindrome?(s, first_index)
      s.split("").each_with_index do |second_value, second_index|
        next if second_index <= first_index ||
                center?(s, second_index) ||
                (position_palindrome?(s, second_index) && !center?(s, second_index)) ||
                equal_values?(s[first_index], s[second_index]) ||
                (center?(s, second_index) && !need_to_change_center?(s, s[second_index]))
        s[first_index] = invert_number(s[first_index])
        s[second_index] = invert_number(s[second_index])
        minimal_number_of_steps = minimal_number_of_steps.next
        puts "STEP: After #{minimal_number_of_steps} step(s): #{s}"
        break
      end
      break
    end
  end
  minimal_number_of_steps
end

def invert_number(number)
  return "0" if number == "1"

  "1"
end

def equal_values?(v1, v2)
  v1 == v2
end

def need_to_change_center?(s, center_value)
  odd?(binary_length(s)) && even?(number_count(s, center_value.to_i))
end

def center?(s, second_index)
  odd?(binary_length(s)) && (binary_length(s) / 2).floor == second_index
end

def center_position(s)
  (binary_length(s) / 2).floor
end

def position_palindrome?(s, position)
  s[position] == s[relative_position_index(s, position)]
end

def possible_palindrome?(s)
  (even?(s.length) && even?(number_count(s, 0)) && even?(number_count(s, 1))) || (odd?(s.length))
end

def even?(number)
  number % 2 == 0
end

def odd?(number)
  !even?(number)
end

def number_count(s, number)
  count = 0
  0.upto(s.length - 1) do |i|
    count = count + 1 if number == s[i].to_i
  end
  count
end

def palindrome?(s)
  problem_found = false
  0.upto(s.length - 1) do |i|
    problem_found = true if s[i] != s[binary_length(s) - (i + 1)]
    break if i == (binary_length(s) / 2) - 1
  end
  return false if problem_found
  
  true
end

def binary_length(s)
  s.length
end

def relative_position_index(s, position)
  binary_length(s) - (position + 1)
end

# s = '1'
# possible_palindrome?(s)

# s = '10001001110001011101100010011100010111011000100111000101110110001001110001011101100010011100010111011000100111000101110110001001110001011101100010011100010111011000100111000101110110001001110001011101100010011100010111011000100111000101110110001001110001011101100010011100010111011000100111000101110110001001110001011101100010011100010111011000100111000101110110001001110001011101100010011100010111011000100111000101110110001001110001011101100010011100010111011000100111000101110110001001110001011101100010011100010111011000100111000101110110001001110001011101100010011100010111011000100111000101110110001001110001011101100010011100010111011000100111000101110110001001110001011101100010011100010111011011101000111001000110111010001110010001101110100011100100011011101000111001000110111010001110010001101110100011100100011011101000111001000110111010001110010001101110100011100100011011101000111001000110111010001110010001101110100011100100011011101000111001000110111010001110010001101110100011100100011011101000111001000110111010001110010001101110100011100100011011101000111001000110111010001110010001101110100011100100011011101000111001000110111010001110010001101110100011100100011011101000111001000110111010001110010001101110100011100100011011101000111001000110111010001110010001101110100011100100011011101000111001000110111010001110010001101110100011100100011011101000111001000110111010001110010001'
# palindrome?(s)

s = '0001110'
minSwapsRequired(s)

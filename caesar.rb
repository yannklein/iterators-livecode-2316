# Write an #encrypt method that takes a text parameter (string) 
# and makes a 3-letter left shift in the alphabet:

# Example:
# Text: "THE QUICK BROWN FOX JUMPS OVER THE LAZY DOG"
# Cipher: "QEB NRFZH YOLTK CLU GRJMP LSBO QEB IXWV ALD"

# Modulo:
# p  12 % 5 # the remainder of 12/5 5*2 + (2)
# p  0 % 3 # 3*0 + (0)
# p  1 % 3 # 3*0 + (1)
# p  2 % 3 # 3*0 + (2)
# p  3 % 3 # 3*1 + (0)
# p  4 % 3 # 3*1 + (1)
# ...

# Method signature:
# Name: encrypt
# Params: sentence (String)
# Return: cypher (String)


# Pseudocode:

# 0. define an array with the alphabet
# 1. split each letters, store it in an array
# 2. iterate over each letter (.map)
  # 2.5 if char is a space, ignore
  # 3. get the index of the letter in the alphabet
  # 4. get the letter -3 index away, store it in the new array
# 5. join the new array

# Code:

def encrypt(sentence, shift = -3)
  alphabet = ('A'..'Z').to_a
  letters = sentence.split("")
  encrypted_letters = letters.map do |letter|
    if alphabet.include?(letter) 
      letter_index = alphabet.index(letter)
      alphabet[(letter_index + shift) % 26]
      # 0 ---> 22, 23, 24, 25
      # 3 ---> 25, 26, 27, 28   %26
      # 3 ---> 26, 0,  1,  2
    else
      letter
    end
  end
  encrypted_letters.join
end

def decrypt(sentence)
  encrypt(sentence, 3)
end

# Bonus!
encrypted_text = "FK ZOVMQLDOXMEV, X ZXBPXO ZFMEBO, XIPL HKLTK XP ZXBPXO'P ZFMEBO, QEB PEFCQ ZFMEBO, ZXBPXO'P ZLAB LO ZXBPXO PEFCQ, FP LKB LC QEB PFJMIBPQ XKA JLPQ TFABIV HKLTK BKZOVMQFLK QBZEKFNRBP. FQ FP X QVMB LC PRYPQFQRQFLK ZFMEBO FK TEFZE BXZE IBQQBO FK QEB MIXFKQBUQ FP OBMIXZBA YV X IBQQBO PLJB CFUBA KRJYBO LC MLPFQFLKP ALTK QEB XIMEXYBQ. CLO BUXJMIB, TFQE X IBCQ PEFCQ LC 3, A TLRIA YB OBMIXZBA YV X, B TLRIA YBZLJB Y, XKA PL LK. QEB JBQELA FP KXJBA XCQBO GRIFRP ZXBPXO, TEL RPBA FQ FK EFP MOFSXQB ZLOOBPMLKABKZB."

p decrypt(encrypted_text)




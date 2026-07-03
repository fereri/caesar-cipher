def cipher(string, key)
    # stores the cipher of the word.
    new_cipher = []

    # split string into its letters including <space>.
    letters = string.split("")
    p letters

    for letter in letters
# stores the numerical value of the characters in letters.
      value = letter.ord
      p value
# stores the <space> in array.
      if value == 32
        new_cipher.push(value.chr)
# check to see if value is between a to z.
      elsif (value >= 97) and (value <= 122)
        new_value = value + key
        p new_value
# revert value back to A if goes past 122.
        if new_value > 122
            new_value -= 26
            p new_value
        end
        p new_value
        cipher = new_value.chr
        new_cipher.push(cipher)
# check to see if value is between a to z.
      elsif (value >= 65) and (value <= 90)
        new_value = value + key
# revert value back to A if goes past 90.
        if new_value > 90
          new_value -= 26
        end
        cipher = new_value.chr
        new_cipher.push(cipher)
      end

    end

    ciphered = new_cipher.join
    p ciphered
end

cipher("zorz zoo", 3)
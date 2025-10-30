import strutils, random, times

# Seed the random number generator
randomize()

# Function to format a full name
proc formatFullName(firstName, middleName, lastName: string): string =
  result = firstName.capitalizeAscii() & " "
  if middleName.len > 0:
    result &= middleName.capitalizeAscii() & " "
  result &= lastName.capitalizeAscii()

# Function to generate a random filename
proc generateRandomFilename(): string =
  let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
  result = "name_"
  for i in 0..9:  # Add 10 random characters
    result &= chars[rand(chars.high)]
  result &= ".txt"

# Main program
let firstName = "juan"
let middleName = "pablo"
let lastName = "gomez"

let formattedName = formatFullName(firstName, middleName, lastName)
let randomFilename = generateRandomFilename()

echo "Formatted name: ", formattedName
echo "Random filename: ", randomFilename

# Write the formatted name to the file
writeFile(randomFilename, formattedName)

echo "Name saved to file: ", randomFilename
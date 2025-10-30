import std/strutils
import std/random
import std/os

# Function to format a full name
proc formatFullName(firstName: string, lastName: string): string =
  # Capitalize the first letter of each name and make the rest lowercase
  let formattedFirstName = if firstName.len > 0: firstName[0].toUpperAscii() & firstName[1..^1].toLowerAscii() else: firstName
  let formattedLastName = if lastName.len > 0: lastName[0].toUpperAscii() & lastName[1..^1].toLowerAscii() else: lastName
  result = formattedFirstName & " " & formattedLastName

# Function to generate a random filename
proc generateRandomFilename(extension: string = ".txt"): string =
  const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
  var randomName = ""
  for i in 0..10:  # Generate 11 random characters
    randomName.add(chars[rand(chars.high)])
  result = randomName & extension

# Main program
proc main() =
  # Example names to format
  let firstName = "jOhN"
  let lastName = "dOe"
  
  # Format the full name
  let fullName = formatFullName(firstName, lastName)
  echo "Formatted name: ", fullName
  
  # Generate a random filename
  let randomFilename = generateRandomFilename()
  echo "Saving to file: ", randomFilename
  
  # Write the formatted name to the file
  writeFile(randomFilename, fullName)
  echo "Name saved to file successfully!"

# Run the main procedure
main()
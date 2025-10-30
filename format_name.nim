import std/strutils
import std/random
import std/os

# Function to format a full name
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii & " " & lastName.capitalizeAscii

# Generate a random filename
proc generateRandomFilename(): string =
  result = "formatted_name_" & rand(1000000).int.toHex() & ".txt"

# Main program
let firstName = "juan"
let lastName = "perez"
let formattedName = formatFullName(firstName, lastName)
let randomFilename = generateRandomFilename()

# Write the formatted name to the random file
writeFile(randomFilename, formattedName)
echo "Nombre formateado '", formattedName, "' guardado en '", randomFilename, "'"
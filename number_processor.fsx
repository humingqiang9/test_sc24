open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Example: square each number
    |> List.filter (fun x -> x > 10)  // Example: keep only numbers > 10

// Function to generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "%s%s" randomString extension

// Main program
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
let processedNumbers = processNumbers numbers

// Generate a random filename
let fileName = generateRandomFileName ".txt"

// Write the processed numbers to the file
let content = 
    processedNumbers
    |> List.map string
    |> String.concat "\n"

File.WriteAllText(fileName, content)

printfn "Processed numbers: %A" processedNumbers
printfn "Saved to file: %s" fileName
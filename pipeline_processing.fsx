open System
open System.IO

// Function to process data using pipeline
let processData data =
    data
    |> List.map (fun x -> x * 2)  // Double each element
    |> List.filter (fun x -> x > 10)  // Keep only elements greater than 10
    |> List.sort  // Sort the results
    |> List.rev  // Reverse the order

// Function to save data to a file with random name
let saveToFileWithRandomName processedData =
    let random = Random()
    let randomFileName = sprintf "output_%d.txt" (random.Next(10000, 99999))
    let content = processedData |> List.map string |> String.concat "\n"
    File.WriteAllText(randomFileName, content)
    printfn "Data saved to file: %s" randomFileName
    randomFileName

// Example usage
let originalData = [1; 3; 5; 7; 9; 11; 13; 15; 17; 19]
let processedData = originalData |> processData
printfn "Original data: %A" originalData
printfn "Processed data: %A" processedData

let fileName = processedData |> saveToFileWithRandomName
printfn "File created: %s" fileName
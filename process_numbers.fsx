open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x) // Square each number
    |> List.filter (fun x -> x > 10) // Keep only numbers greater than 10
    |> List.sort // Sort the results

// Generate a random filename
let random = Random()
let randomFileName = sprintf "output_%d.txt" (random.Next(10000, 99999))

// Sample list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers numbers

// Convert the results to a string
let output = 
    processedNumbers 
    |> List.map string 
    |> String.concat "\n"

// Write the results to the file
File.WriteAllText(randomFileName, output)

printfn "Processed numbers: %A" processedNumbers
printfn "Results saved to: %s" randomFileName
// F# program to process a list of numbers and save to a file with random name

open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let randomPart = String.init 8 (fun _ -> 
        let num = random.Next(0, 36)
        if num < 10 then char (48 + num) else char (55 + num)) // 0-9, A-Z
    sprintf "output_%s%s" randomPart extension

// Function to process a list of numbers (example: square each number)
let processNumbers numbers =
    List.map (fun x -> x * x) numbers

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers numbers

// Generate a random filename
let fileName = generateRandomFileName ".txt"

// Convert the processed numbers to a string
let content = 
    processedNumbers 
    |> List.map string 
    |> String.concat ", "

// Write the content to the file
File.WriteAllText(fileName, content)

printfn "Original numbers: %A" numbers
printfn "Processed numbers: %A" processedNumbers
printfn "Results saved to file: %s" fileName
// F# program to process a list of numbers

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Function to calculate sum
let sumList lst = List.sum lst

// Function to calculate average
let average lst = 
    if List.isEmpty lst then 0.0
    else 
        let sum = List.sum lst
        float sum / float (List.length lst)

// Function to find even numbers
let evenNumbers lst = List.filter (fun x -> x % 2 = 0) lst

// Function to find odd numbers
let oddNumbers lst = List.filter (fun x -> x % 2 <> 0) lst

// Function to square each number
let squareNumbers lst = List.map (fun x -> x * x) lst

// Process the numbers
let total = sumList numbers
let avg = average numbers
let evens = evenNumbers numbers
let odds = oddNumbers numbers
let squares = squareNumbers numbers

// Print results
printfn "Original list: %A" numbers
printfn "Sum: %d" total
printfn "Average: %.2f" avg
printfn "Even numbers: %A" evens
printfn "Odd numbers: %A" odds
printfn "Squared numbers: %A" squares

// Additional processing: find numbers greater than 5
let greaterThanFive = List.filter (fun x -> x > 5) numbers
printfn "Numbers greater than 5: %A" greaterThanFive
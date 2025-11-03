#!/usr/bin/env groovy

// Define a closure to manipulate collections
def collectionManipulator = { collection ->
    return [
        // Filter even numbers
        evens: { it.findAll { num -> num % 2 == 0 } },
        // Square each element
        squares: { it.collect { num -> num * num } },
        // Get sum of all elements
        sum: { it.sum() },
        // Get maximum value
        max: { it.max() },
        // Get minimum value
        min: { it.min() },
        // Double each element
        double: { it.collect { num -> num * 2 } }
    ]
}

// Example usage
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println "Original collection: ${numbers}"

def manipulator = collectionManipulator(numbers)

println "Even numbers: ${manipulator.evens(numbers)}"
println "Squares: ${manipulator.squares(numbers)}"
println "Sum: ${manipulator.sum(numbers)}"
println "Max: ${manipulator.max(numbers)}"
println "Min: ${manipulator.min(numbers)}"
println "Doubled: ${manipulator.double(numbers)}"

// Another example with strings
def words = ["hello", "world", "groovy", "closure", "collections"]

println "\nOriginal words: ${words}"
println "Words in uppercase: ${words.collect { it.toUpperCase() }}"
println "Words with length > 5: ${words.findAll { it.length() > 5 }}"
println "Length of each word: ${words.collect { it.length() }}"

// Closure that can be reused with different collections
def processCollection = { closure, collection ->
    return collection.collect(closure)
}

// Using the reusable closure
def doubledNumbers = processCollection({ it * 2 }, [1, 2, 3, 4, 5])
println "\nDoubled numbers using reusable closure: ${doubledNumbers}"
// Groovy closure to manipulate collections
def processCollection = { collection ->
    // Example: filter even numbers, square them, and sort
    return collection.findAll { it % 2 == 0 }      // Filter even numbers
                 .collect { it * it }              // Square each number
                 .sort()                           // Sort the results
}

// Example usage
def numbers = [5, 2, 8, 1, 9, 4, 3, 6]
def result = processCollection(numbers)

println "Original collection: ${numbers}"
println "Processed collection (even numbers squared and sorted): ${result}"

// Another example: closure that transforms a list of strings
def transformStrings = { stringList ->
    return stringList.collect { it.toUpperCase() }
                     .findAll { it.length() > 3 }
}

def words = ["hello", "hi", "groovy", "java", "a", "closure"]
def transformed = transformStrings(words)

println "Original words: ${words}"
println "Transformed words (uppercase, length > 3): ${transformed}"

// Closure for grouping elements
def groupByLength = { stringList ->
    return stringList.groupBy { it.length() }
}

def grouped = groupByLength(words)
println "Words grouped by length: ${grouped}"
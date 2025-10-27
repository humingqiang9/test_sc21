/**
 * Filters a list of strings based on a provided predicate
 * @param strings The input list of strings to filter
 * @param predicate A function that takes a string and returns true if it should be included in the result
 * @return A new list containing only the strings that match the predicate
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Example usage
fun main() {
    val inputStrings = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that start with 'a'
    val filteredA = filterStrings(inputStrings) { it.startsWith('a') }
    println("Strings starting with 'a': $filteredA")
    
    // Filter strings with length greater than 5
    val filteredLength = filterStrings(inputStrings) { it.length > 5 }
    println("Strings with length > 5: $filteredLength")
    
    // Filter strings containing 'e'
    val filteredE = filterStrings(inputStrings) { it.contains('e') }
    println("Strings containing 'e': $filteredE")
}
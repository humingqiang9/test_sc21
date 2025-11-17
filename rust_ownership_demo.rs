// Rust Ownership Demo
// This program demonstrates the key concepts of ownership in Rust:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. Ownership can be transferred (moved) but not duplicated

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s = String::from("hello"); // s is the owner of the string
        println!("Value: {}", s); // s is valid here
    } // s goes out of scope and the string is dropped

    // Example 2: Move semantics (transfer of ownership)
    println!("\n=== Example 2: Move Semantics ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1's ownership is moved to s2, s1 is no longer valid
        
        // println!("{}", s1); // This would cause a compile error!
        println!("s2: {}", s2);
    }

    // Example 3: Function that takes ownership
    println!("\n=== Example 3: Function Taking Ownership ===");
    {
        let s = String::from("hello");
        takes_ownership(s); // s's ownership is moved to the function
        // println!("{}", s); // This would cause a compile error!
    }

    // Example 4: Function that returns ownership
    println!("\n=== Example 4: Function Returning Ownership ===");
    {
        let s1 = String::from("hello");
        let s2 = gives_ownership(s1); // s1 is moved to the function, and the return value is moved to s2
        println!("Returned value: {}", s2);
    }

    // Example 5: Clone to avoid moving ownership
    println!("\n=== Example 5: Clone to Avoid Moving Ownership ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // Deep copy, both s1 and s2 are valid
        println!("s1: {}, s2: {}", s1, s2);
    }

    // Example 6: Copy types (like integers) behave differently
    println!("\n=== Example 6: Copy Types (No Ownership Transfer) ===");
    {
        let x = 5;
        let y = x; // x is copied to y, both are valid (integers implement Copy trait)
        println!("x: {}, y: {}", x, y); // Both are valid
    }
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that returns ownership of a String
fn gives_ownership(some_string: String) -> String {
    println!("Function received ownership of: {}", some_string);
    some_string // Return ownership to the caller
}
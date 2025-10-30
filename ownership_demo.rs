// Rust Ownership Concepts Demonstration

fn main() {
    println!("=== Rust Ownership Concepts ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    // println!("{}, world!", s1); // This would cause a compile error
    println!("s2 = {}", s2);
    println!("s1 is no longer valid after the move\n");

    // 2. Ownership with functions
    println!("2. Ownership with Functions:");
    let s3 = String::from("hello");
    let len = calculate_length(s3); // s3 is moved into the function
    // println!("The value of s3 is: {}", s3); // This would cause a compile error
    println!("The length of the string is: {}", len);
    println!("s3 is no longer valid after being passed to function\n");

    // 3. Using references to avoid taking ownership
    println!("3. Using References (Borrowing):");
    let s4 = String::from("hello");
    let len2 = calculate_length_with_reference(&s4); // s4 is borrowed, not moved
    println!("The value of s4 is: {}", s4); // This works because s4 wasn't moved
    println!("The length of the string is: {}", len2);
    println!("s4 remains valid after being borrowed\n");

    // 4. Mutable references
    println!("4. Mutable References:");
    let mut s5 = String::from("hello");
    println!("Before modification: {}", s5);
    change(&mut s5); // Pass a mutable reference
    println!("After modification: {}", s5);
    println!("Can modify string through mutable reference\n");

    // 5. Multiple immutable references vs mutable reference
    println!("5. Reference Rules:");
    let s6 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s6;
    let r2 = &s6;
    println!("r1: {}, r2: {} (multiple immutable references)", r1, r2);
    
    // But we cannot have a mutable reference while immutable references exist
    // let r3 = &mut s6; // This would cause a compile error
    // println!("{}, {}, {}", r1, r2, r3);
    
    // After immutable references go out of scope, we can have mutable reference
    {
        let r1 = &s6;
        let r2 = &s6;
        println!("Inside scope - r1: {}, r2: {}", r1, r2);
    } // r1 and r2 go out of scope here
    
    let r3 = &mut s6;
    println!("After scope - r3: {} (mutable reference now allowed)", r3);
    println!("Reference borrowing rules demonstrated\n");

    // 6. Dangling references prevention
    println!("6. Dangling Reference Prevention:");
    let reference_to_nothing = dangle_prevention();
    println!("Successfully returned an owned value instead of a dangling reference: {}", reference_to_nothing);
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
} // s goes out of scope and is dropped here

// Function that borrows a reference to a String (doesn't take ownership)
fn calculate_length_with_reference(s: &String) -> usize {
    s.len()
} // s is a reference, so nothing is dropped here

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}

// Function that demonstrates how to avoid returning a dangling reference
fn dangle_prevention() -> String {
    let s = String::from("hello");
    // Return the owned value instead of a reference
    s
    // If we tried to return &s, it would be a dangling reference
    // because s would go out of scope at the end of the function
}
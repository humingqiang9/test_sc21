// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // 所有权从s1转移到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经被转移
    println!("s2: {}", s2);

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数内部
    // println!("{}", s3); // 这行会报错

    let x = 5;
    make_copy(x); // x是Copy类型，值被复制而不是移动
    println!("x is still valid: {}", x); // 这行可以正常执行

    // 3. 返回值的所有权转移
    println!("\n=== 返回值的所有权转移 ===");
    let s4 = gives_ownership(); // 函数返回值的所有权转移给s4
    println!("s4: {}", s4);
    
    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5); // 所有权先转移再返回
    println!("s6: {}", s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 传递可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用示例（注释掉，因为这会导致编译错误）
    // println!("\n=== 悬垂引用（被阻止） ===");
    // let reference_to_nothing = dangle(); // 这行会导致编译错误
}

// 函数获取String的所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数接收Copy类型的值（不会转移所有权）
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，所以不会影响原始值
}

// 函数返回String，转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回值的所有权转移给调用者
}

// 函数接收String并返回String，所有权先转移再返回
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回值的所有权转移给调用者
}

// 函数接收引用，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len() // s是引用，不拥有所有权，所以不会在函数结束时被丢弃
}

// 函数修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 尝试返回悬垂引用（这会导致编译错误）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s // s离开作用域，值被丢弃，返回悬垂引用
// }

// 正确的替代方法：返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s // 转移所有权而不是返回引用
}
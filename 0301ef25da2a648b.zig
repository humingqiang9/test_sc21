// Zig error handling using union types and enums

// Define a custom error set
const MyErrors = error{
    FileNotFound,
    PermissionDenied,
    OutOfMemory,
    InvalidInput,
};

// Define an enum for different operation types
const Operation = enum {
    Add,
    Subtract,
    Multiply,
    Divide,
};

// Define a union to represent either a result or an error
const Result = union(enum) {
    value: f64,
    err: MyErrors,

    // Function to check if the result is an error
    pub fn isError(self: Result) bool {
        return switch (self) {
            .err => true,
            .value => false,
        };
    }

    // Function to get the value, panics if it's an error
    pub fn unwrap(self: Result) f64 {
        return switch (self) {
            .value => |v| v,
            .err => unreachable, // This should only be called when we know it's not an error
        };
    }

    // Function to get the error, panics if it's not an error
    pub fn getError(self: Result) MyErrors {
        return switch (self) {
            .err => |e| e,
            .value => unreachable, // This should only be called when we know it's an error
        };
    }
};

// A function that performs calculations and might return an error
fn performOperation(op: Operation, a: f64, b: f64) Result {
    switch (op) {
        Operation.Add => return Result{ .value = a + b },
        Operation.Subtract => return Result{ .value = a - b },
        Operation.Multiply => return Result{ .value = a * b },
        Operation.Divide => {
            if (b == 0) {
                return Result{ .err = MyErrors.InvalidInput };
            }
            return Result{ .value = a / b };
        },
    }
}

const std = @import("std");

// A function that simulates file operations that might fail
fn readFile(filename: []const u8) Result {
    // Simulate different possible outcomes based on the filename
    if (std.mem.eql(u8, filename, "missing.txt")) {
        return Result{ .err = MyErrors.FileNotFound };
    } else if (std.mem.eql(u8, filename, "protected.txt")) {
        return Result{ .err = MyErrors.PermissionDenied };
    } else {
        // Simulate successful read with a numeric value
        return Result{ .value = 42.0 };
    }
}

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    // Example 1: Safe division (should succeed)
    const result1 = performOperation(Operation.Divide, 10, 2);
    try stdout.print("10 / 2 = ", .{});
    if (!result1.isError()) {
        try stdout.print("{d}\n", .{result1.unwrap()});
    } else {
        try stdout.print("Error: {}\n", .{result1.getError()});
    }
    
    // Example 2: Division by zero (should fail)
    const result2 = performOperation(Operation.Divide, 10, 0);
    try stdout.print("10 / 0 = ", .{});
    if (!result2.isError()) {
        try stdout.print("{d}\n", .{result2.unwrap()});
    } else {
        try stdout.print("Error: {}\n", .{result2.getError()});
    }
    
    // Example 3: Addition (should succeed)
    const result3 = performOperation(Operation.Add, 15, 25);
    try stdout.print("15 + 25 = ", .{});
    if (!result3.isError()) {
        try stdout.print("{d}\n", .{result3.unwrap()});
    } else {
        try stdout.print("Error: {}\n", .{result3.getError()});
    }
    
    // Example 4: Reading a missing file (should fail)
    const result4 = readFile("missing.txt");
    try stdout.print("Reading 'missing.txt' = ", .{});
    if (!result4.isError()) {
        try stdout.print("{d}\n", .{result4.unwrap()});
    } else {
        try stdout.print("Error: {}\n", .{result4.getError()});
    }
    
    // Example 5: Reading a valid file (should succeed)
    const result5 = readFile("valid.txt");
    try stdout.print("Reading 'valid.txt' = ", .{});
    if (!result5.isError()) {
        try stdout.print("{d}\n", .{result5.unwrap()});
    } else {
        try stdout.print("Error: {}\n", .{result5.getError()});
    }
    
    // Example 6: Using catch to handle errors
    const result6 = performOperation(Operation.Multiply, 6, 7) catch 0.0;
    try stdout.print("6 * 7 with catch = {d}\n", .{result6});
    
    // Example 7: Using if/else pattern matching
    const result7 = performOperation(Operation.Divide, 100, 4);
    if (result7) |value| {
        try stdout.print("Successfully calculated: {d}\n", .{value});
    } else |err| {
        try stdout.print("Calculation failed with error: {}\n", .{err});
    }
}
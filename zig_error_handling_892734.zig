// Zig error handling with union enums

// Define custom error set
const MyError = error{
    FileNotFound,
    PermissionDenied,
    OutOfMemory,
    InvalidInput,
};

// Define a union enum for result type
const Result = union(enum) {
    ok: i32,      // Success case with value
    err: MyError, // Error case
};

// Function that may return an error
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .err = MyError.InvalidInput };
    }
    return Result{ .ok = a / b };
}

// Function that handles the union enum result
fn handleResult(result: Result) void {
    // Use switch to handle both cases
    switch (result) {
        .ok => |value| {
            std.debug.print("Division result: {d}\n", .{value});
        },
        .err => |err| {
            std.debug.print("Error occurred: {any}\n", .{err});
        },
    }
}

// Alternative function using Zig's built-in error union type (T!U)
fn safeDivide(a: i32, b: i32) MyError!i32 {
    if (b == 0) {
        return MyError.InvalidInput;
    }
    return a / b;
}

// Function to handle error union
fn handleErrorUnion() void {
    // Using catch to handle error
    const result = safeDivide(10, 0) catch |err| {
        std.debug.print("Caught error: {any}\n", .{err});
        return;
    };
    
    std.debug.print("Division result: {d}\n", .{result});
}

// Function to propagate error
fn callSafeDivide() MyError!void {
    const result = try safeDivide(20, 4);
    std.debug.print("Successful division: {d}\n", .{result});
}

const std = @import("std");

pub fn main() void {
    std.debug.print("Zig Error Handling with Union Enums\n", .{});
    std.debug.print("===============================\n", .{});
    
    // Test union enum error handling
    std.debug.print("\n1. Using custom union enum:\n", .{});
    handleResult(divide(10, 2));  // Should succeed
    handleResult(divide(10, 0));  // Should fail
    
    // Test error union type
    std.debug.print("\n2. Using Zig's built-in error union:\n", .{});
    handleErrorUnion();
    
    // Test error propagation
    std.debug.print("\n3. Using try keyword for error propagation:\n", .{});
    callSafeDivide() catch |err| {
        std.debug.print("Error in callSafeDivide: {any}\n", .{err});
    };
    
    // Example of error union with defer/errdefer
    std.debug.print("\n4. Using errdefer for cleanup on error:\n", .{});
    processWithCleanup() catch |err| {
        std.debug.print("Error in processWithCleanup: {any}\n", .{err});
    };
}

fn processWithCleanup() MyError!void {
    var buffer = try std.heap.page_allocator.alloc(u8, 100);
    defer std.heap.page_allocator.free(buffer);
    
    errdefer std.debug.print("Cleaning up after error\n", .{});
    
    // Simulate an error
    return MyError.OutOfMemory;
}
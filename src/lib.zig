const pyoz = @import("PyOZ");
const Point = @import("point.zig");
const skip_list = @import("skip_list.zig");

// ============================================================================
// Define your functions here
// ============================================================================

/// Add two integers
fn add(a: i64, b: i64) i64 {
    return a + b;
}

/// Multiply two floats
fn multiply(a: f64, b: f64) f64 {
    return a * b;
}

/// Greet someone by name
fn greet(name: []const u8) ![]const u8 {
    _ = name;
    return "Hello aum from skiplist_pyoz!";
}

// ============================================================================
// Module definition
// ============================================================================

pub const Module = pyoz.module(.{
    .name = "skiplist_pyoz",
    .doc = "skiplist_pyoz - A Python extension module built with PyOZ",
    .funcs = &.{
        pyoz.func("add", add, "Add two integers"),
        pyoz.func("multiply", multiply, "Multiply two floats"),
        pyoz.func("greet", greet, "Return a greet"),
    },
    .classes = &.{
        pyoz.class("Point", Point),
        pyoz.class("SkipList", skip_list.SkipList(f64)),
    },
    // .from = &.{
    //     pyoz.withSource(@import("point.zig"), @embedFile("point.zig")),
    // },
});

// Required: forces analysis of all pub decls so PyInit_ is exported.
comptime {
    for (@typeInfo(@This()).@"struct".decls) |decl| {
        _ = @field(@This(), decl.name);
    }
}

const pyoz = @import("PyOZ");
const Self = @This();
const std = @import("std");

// Define a struct - it becomes a Python class
x: f64,
y: f64,

/// Methods take *const Self or *Self as first parameter
pub fn magnitude(self: *const Self) f64 {
    return @sqrt(self.x * self.x + self.y * self.y);
}

pub fn scale(self: *Self, factor: f64) void {
    self.x *= factor;
    self.y *= factor;
}

pub const __doc__: [*:0]const u8 = "A 2D point with x and y coordinates.";
pub const magnitude__doc__: [*:0]const u8 = "Calculate the distance from origin.";
pub const scale__doc__: [*:0]const u8 = "Scale the point.";

/// Static methods don't take self
pub fn origin() Self {
    return .{ .x = 0.0, .y = 0.0 };
}
pub fn __repr__(self: *const Self, buf: []u8) []const u8 {
    return std.fmt.bufPrint(buf, "Point(x={}, y={})", .{ self.x, self.y }) catch "MyStruct(?)";
}
pub fn __new__(args: pyoz.Args(struct { x: f64, y: f64 })) Self {
    return .{ .x = args.value.x, .y = args.value.y };
}

pub fn __add__(self: *const Self, other: *const Self) Self {
    return .{ .x = self.x + other.x, .y = self.y + other.y };
}

// pub const Point = struct {
//     pub const __doc__: [*:0]const u8 = "A 2D point with x and y coordinates.";
//
//     x: f64,
//     y: f64,
//
//     pub fn __new__(x: f64, y: f64) Point {
//         return .{ .x = x, .y = y };
//     }
//
//     pub fn magnitude(self: *const Point) f64 {
//         return @sqrt(self.x * self.x + self.y * self.y);
//     }
//
//     pub fn scale(self: *Point, factor: f64) void {
//         self.x *= factor;
//         self.y *= factor;
//     }
//
//     pub fn __add__(self: *const Point, other: *const Point) Point {
//         return .{ .x = self.x + other.x, .y = self.y + other.y };
//     }
//
//     pub fn __repr__(self: *const Point, buf: []u8) []const u8 {
//         return std.fmt.bufPrint(buf, "Point(x={d}, y={d})", .{ self.x, self.y }) catch "Point(?)";
//     }
//
//     pub fn origin() Point {
//         return .{ .x = 0.0, .y = 0.0 };
//     }
// };

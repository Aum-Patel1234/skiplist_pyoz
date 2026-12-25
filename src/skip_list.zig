const std = @import("std");
const Allocator = std.mem.Allocator;

const LEVEL_MAX = 16;

fn Node(comptime T: type) type {
    return struct {
        const Self = @This();

        val: T,
        levels: []?*Self,

        fn create_node(allocator: Allocator, val: T, level_size: usize) !*Self {
            var new_node = try allocator.create(Self);
            new_node.val = val;
            new_node.levels = try allocator.alloc(?*Self, level_size);
            // NOTE: we have to initialize the mem before using
            @memset(new_node.levels, null);
            return new_node;
        }
        fn delete_node(self: *Self, allocator: Allocator) void {
            allocator.free(self.levels);
            allocator.destroy(self);
        }
    };
}

pub fn SkipList(comptime T: type) type {
    return struct {
        const Self = @This();
        pub const __doc__: [*:0]const u8 = "A 2D point with x and y coordinates.";

        _head: *Node(T),
        _prng: std.Random.DefaultPrng,

        inline fn get_level_size(self: *Self) usize {
            return self._prng.random().intRangeAtMostBiased(
                usize,
                1,
                LEVEL_MAX,
            );
        }

        pub fn __new__() Self {
            const allocator = std.heap.page_allocator;
            const new_node = Node(T).create_node(
                allocator,
                std.math.floatMin(f64),
                LEVEL_MAX,
            ) catch unreachable;
            return .{
                ._head = new_node,
                ._prng = std.Random.DefaultPrng.init(42),
            };
        }

        fn fill_prev_nodes(self: Self, prev_nodes: *[LEVEL_MAX]?*Node(T), val: T) *Node(T) {
            _ = val;
            _ = self;
            _ = prev_nodes;
        }

        pub fn add(self: *Self, val: T) error{MemoryError}!void {
            _ = self;
            _ = val;
        }

        pub fn search(self: *Self, val: T) bool {
            _ = self;
            _ = val;
            return true;
        }
        pub fn delete(self: *Self, val: T) bool {
            _ = self;
            _ = val;
            return true;
        }
    };
}

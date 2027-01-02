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
            // IMPORTANT: we have to initialize the mem before using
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
        pub const __doc__: [*:0]const u8 = "Implement SkipList using PyOZ.";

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
                // std.math.floatMin(f64),
                -1,
                LEVEL_MAX,
            ) catch unreachable;
            return .{
                ._head = new_node,
                ._prng = std.Random.DefaultPrng.init(42),
            };
        }
        pub fn __del__(self: *Self) void {
            std.debug.print("Cleaning  up the Skiplist.\n", .{});
            var temp: ?*Node(T) = self._head;
            const allocator = std.heap.page_allocator;
            while (temp) |node| {
                temp = node.levels[0];
                node.delete_node(allocator);
            }
        }

        fn fill_prev_nodes(self: Self, prev_nodes: *[LEVEL_MAX]?*Node(T), val: T, size: usize) *Node(T) {
            for (0..LEVEL_MAX) |i|
                prev_nodes[i] = self._head;

            var temp = self._head;
            var top: usize = size;
            while (top > 0) {
                top -= 1;
                var current = temp;
                while (current.levels[top]) |next_node| {
                    if (next_node.val >= val)
                        break;
                    current = next_node;
                }
                temp = current;
                prev_nodes[top] = temp;
            }

            return temp;
        }

        pub fn add(self: *Self, val: T) error{MemoryError}!void {
            const allocator = std.heap.page_allocator;
            const new_node = Node(T).create_node(
                allocator,
                val,
                self.get_level_size(),
            ) catch return error.MemoryError;

            var prev_nodes: [LEVEL_MAX]?*Node(T) = @splat(null);
            const size = new_node.levels.len;
            // std.debug.print("\t\t\tinserting {}, size = {}\n", .{ val, new_node.levels.len });
            const pn = self.fill_prev_nodes(&prev_nodes, val, size);
            std.debug.print("\n", .{});

            for (0..size) |i| {
                new_node.levels[i] = prev_nodes[i].?.levels[i];
                prev_nodes[i].?.levels[i] = new_node;
            }

            _ = pn;
            // std.debug.print("prev node = {}\n", .{pn.val});
        }
        pub fn traverse(self: *Self) void {
            var temp = self._head;
            std.debug.print("taraverse: ", .{});
            while (temp.levels[0]) |node| {
                std.debug.print("{}(len = {}) -> ", .{ node.val, node.levels.len });
                temp = node;
            }
            std.debug.print("\n", .{});
        }

        pub fn search(self: *Self, val: T) bool {
            var prev_nodes: [LEVEL_MAX]?*Node(T) = @splat(null);
            const pn = self.fill_prev_nodes(&prev_nodes, val, LEVEL_MAX);
            if (pn.levels[0]) |next_nod| {
                return next_nod.val == val;
            }
            return false;
        }
        pub fn delete(self: *Self, val: T) bool {
            var prev_nodes: [LEVEL_MAX]?*Node(T) = @splat(null);
            const pn = self.fill_prev_nodes(&prev_nodes, val, LEVEL_MAX);
            if (pn.levels[0]) |next_nod| {
                if (next_nod.val != val)
                    return false;

                for (0..next_nod.levels.len) |i| {
                    prev_nodes[i].?.levels[i] = next_nod.levels[i];
                }
                const allocator = std.heap.page_allocator;
                next_nod.delete_node(allocator);

                return true;
            } else return false;
        }
    };
}

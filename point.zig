const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(blk: {
        var seed: u64 = undefined;
        try std.posix.getrandom(std.mem.asBytes(&seed));
        break :blk seed;
    });
    const random = prng.random();
    
    const allocator = std.heap.page_allocator;
    var filename = try std.fmt.allocPrint(allocator, "point_data_{d}.bin", .{random.int(u32)});
    defer allocator.free(filename);
    
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем точку в бинарном формате
    try file.writer().writeStruct(point);
    
    std.debug.print("Point {{x: {d}, y: {d}}} saved to file: {s}\n", .{ point.x, point.y, filename });
}
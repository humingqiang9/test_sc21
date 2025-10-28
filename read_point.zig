const std = @import("std");

// Структура для хранения информации о точке (должна совпадать с оригинальной)
const Point = struct {
    x: f32,
    y: f32,
    z: f32 = 0.0,  // По умолчанию z = 0
};

pub fn main() !void {
    // Открываем бинарный файл для чтения
    const file = try std.fs.cwd().openFile("point_data.bin", .{ .mode = .read_only });
    defer file.close();
    
    // Читаем данные в переменную типа Point
    var point: Point = undefined;
    _ = try file.read(std.mem.asBytes(&point));
    
    // Выводим информацию о точке
    std.debug.print("Point coordinates from file: x = {d}, y = {d}, z = {d}\n", .{ point.x, point.y, point.z });
}
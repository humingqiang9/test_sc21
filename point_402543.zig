const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    z: f32 = 0.0,  // По умолчанию z = 0
};

// Функция для создания новой точки
fn createPoint(x: f32, y: f32, z: f32) Point {
    return Point{ .x = x, .y = y, .z = z };
}

// Основная функция
pub fn main() !void {
    // Создание экземпляра точки
    var point = Point{ .x = 3.5, .y = 7.2, .z = 1.8 };
    
    // Вывод информации о точке
    std.debug.print("Point coordinates: x = {d}, y = {d}, z = {d}\n", .{ point.x, point.y, point.z });
    
    // Работа с файлами
    const file = try std.fs.cwd().createFile("point_data.bin", .{});
    defer file.close();
    
    // Запись точки в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Point data saved to point_data.bin\n", .{});
}
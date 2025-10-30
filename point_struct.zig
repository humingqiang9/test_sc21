// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования структуры
const std = @import("std");

pub fn main() void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    std.debug.print("Point: x = {d}, y = {d}\n", .{ point.x, point.y });
}
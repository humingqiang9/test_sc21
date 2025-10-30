#!/usr/bin/env lua

-- Load the MyTable module
local MyTable = require("lua_table_with_metatable")

print("Creating MyTable instances and demonstrating their methods and metatable functionality...")

-- Create instances
local obj1 = MyTable:new(10)
local obj2 = MyTable:new(5)

print("obj1 value: " .. obj1:get_value())  -- Output: 10
print("obj2 value: " .. obj2:get_value())  -- Output: 5

-- Test methods
obj1:increment(3)
print("obj1 after increment(3): " .. obj1:get_value())  -- Output: 13

obj2:multiply(4)
print("obj2 after multiply(4): " .. obj2:get_value())  -- Output: 20

-- Test metamethods
local obj3 = obj1 + obj2
print("obj3 (obj1 + obj2): " .. obj3:get_value())  -- Output: 33

local obj4 = obj1 * 2
print("obj4 (obj1 * 2): " .. obj4:get_value())  -- Output: 26

-- Test __tostring metamethod
print("String representation of obj1: " .. tostring(obj1))

-- Test __eq metamethod
local obj5 = MyTable:new(13)
print("obj1 == obj5: " .. tostring(obj1 == obj5))  -- Output: true

print("Demonstration completed!")
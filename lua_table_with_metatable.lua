-- Create a table with methods using metatables
local MyTable = {}
MyTable.__index = MyTable  -- This allows the table to access its own methods

-- Constructor function to create new instances
function MyTable:new(value)
    local obj = {
        value = value or 0
    }
    setmetatable(obj, self)
    return obj
end

-- Method to get the value
function MyTable:get_value()
    return self.value
end

-- Method to set the value
function MyTable:set_value(new_value)
    self.value = new_value
end

-- Method to increment the value
function MyTable:increment(inc)
    inc = inc or 1
    self.value = self.value + inc
end

-- Method to add another MyTable object's value
function MyTable:add(other)
    if type(other) == "table" and other.get_value then
        self.value = self.value + other:get_value()
    else
        self.value = self.value + other
    end
end

-- Method to multiply the value
function MyTable:multiply(factor)
    self.value = self.value * factor
end

-- Define metamethods
function MyTable.__add(a, b)
    local result = MyTable:new()
    if type(a) == "table" and a.get_value then
        result.value = a:get_value()
    else
        result.value = a
    end
    if type(b) == "table" and b.get_value then
        result.value = result.value + b:get_value()
    else
        result.value = result.value + b
    end
    return result
end

function MyTable.__mul(a, b)
    local result = MyTable:new()
    local val_a = type(a) == "table" and a:get_value() or a
    local val_b = type(b) == "table" and b:get_value() or b
    result.value = val_a * val_b
    return result
end

function MyTable.__tostring(obj)
    return "MyTable value: " .. tostring(obj.value)
end

function MyTable.__eq(a, b)
    return a:get_value() == b:get_value()
end

-- Return the table so it can be used as a module
return MyTable
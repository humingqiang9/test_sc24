-- Create a table with methods using metatables
local MyTable = {}
MyTable.__index = MyTable  -- This allows the table to access its own methods

-- Constructor function to create new instances
function MyTable:new(value)
    local obj = {}
    setmetatable(obj, self)
    obj.value = value or 0
    obj.items = {}
    return obj
end

-- Method to add an item
function MyTable:add_item(item)
    table.insert(self.items, item)
end

-- Method to get the count of items
function MyTable:get_count()
    return #self.items
end

-- Method to get the current value
function MyTable:get_value()
    return self.value
end

-- Method to set the value
function MyTable:set_value(new_value)
    self.value = new_value
end

-- Method to display all items
function MyTable:display_items()
    print("Items in the table:")
    for i, item in ipairs(self.items) do
        print(i .. ": " .. tostring(item))
    end
end

-- Metamethod for addition operator
function MyTable.__add(table1, table2)
    local new_table = MyTable:new(table1.value + table2.value)
    for i, item in ipairs(table1.items) do
        table.insert(new_table.items, item)
    end
    for i, item in ipairs(table2.items) do
        table.insert(new_table.items, item)
    end
    return new_table
end

-- Metamethod for string representation
function MyTable.__tostring(obj)
    return "MyTable with value: " .. obj.value .. " and " .. obj:get_count() .. " items"
end

-- Metamethod for equality comparison
function MyTable.__eq(table1, table2)
    return table1.value == table2.value and table1:get_count() == table2:get_count()
end

-- Create instances and demonstrate usage
local t1 = MyTable:new(10)
t1:add_item("apple")
t1:add_item("banana")

local t2 = MyTable:new(5)
t2:add_item("orange")

print("Table 1:", t1)
print("Table 2:", t2)

t1:display_items()
t2:display_items()

local t3 = t1 + t2
print("After adding t1 and t2:", t3)

print("Are t1 and t2 equal?", t1 == t2)

return MyTable
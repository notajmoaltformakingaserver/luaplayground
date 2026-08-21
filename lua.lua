-- LUA LEARNING PLAYGROUND
--
-- This file is meant to be read from top to bottom and run in small pieces.
-- It uses only the Lua standard library. Most demonstrations are placed in
-- functions so the file does not produce a wall of output when loaded.
--
-- Lua comments start with two hyphens. A long comment uses --[[ ... ]].
-- Lua usually uses 1-based indexes, and variables are global unless declared
-- with local. Prefer local variables: they are faster and prevent name leaks.

local RUN_EXAMPLES = false

local function heading(title)
	print("\n--- " .. title .. " ---")
end

-- 1. VALUES, VARIABLES, AND OPERATORS
local function basics()
	heading("Values and operators")

	local name = "Ada"             -- string
	local age = 36                  -- number (integer or floating point)
	local learning = true           -- boolean
	local nothing = nil             -- absence of a value

	print(name, age, learning, nothing)
	print("text can be joined with ..: " .. name)
	print("math:", 7 + 2, 7 - 2, 7 * 2, 7 / 2, 7 ^ 2, 7 % 2)
	print("floor division (Lua 5.3+):", 7 // 2)
	print("comparisons:", age > 18, name == "Ada", name ~= "Bob")

	-- and/or return one of their operands, not necessarily true/false.
	local nickname = "" or "default" -- an empty string is truthy in Lua
	local display_name = nickname ~= "" and nickname or name
	print("truthy strings:", display_name)

	-- Only false and nil are falsey. 0 and "" are truthy.
	print("truthiness:", not nil, not false, not 0, not "")
end

-- 2. STRINGS
local function string_examples()
	heading("Strings")

	local single = 'single quotes'
	local double = "double quotes"
	local multiline = [[
This is a long string.
It can contain "quotes" and new lines.
]]
	print(single, double, multiline)

	local text = "Lua is small and expressive"
	print(#text, text:upper(), text:lower())
	print(string.sub(text, 1, 3), string.find(text, "small"))
	print(string.gsub("one two two", "two", "three"))
	print(string.format("%s is %d years old", "Ada", 36))

	-- Pattern matching is Lua's lightweight regex-like system.
	local message = "Contact ada@example.com on 2026-08-21"
	local email = string.match(message, "[%w.+-]+@[%w.-]+%.[%a]+")
	local year, month, day = string.match(message, "(%d%d%d%d)-(%d%d)-(%d%d)")
	print("pattern captures:", email, year, month, day)

	for word in string.gmatch("Lua makes scripting fun", "%a+") do
		print("word:", word)
	end
end

-- 3. CONTROL FLOW
local function control_flow()
	heading("Control flow")

	local score = 87
	if score >= 90 then
		print("A")
	elseif score >= 80 then
		print("B")
	else
		print("Keep practicing")
	end

	for number = 1, 5 do
		print("numeric for:", number)
	end
	for number = 10, 2, -2 do
		print("stepping for:", number)
	end

	local count = 3
	while count > 0 do
		print("while:", count)
		count = count - 1
	end

	local answer = 0
	repeat
		answer = answer + 1
	until answer == 3
	print("repeat-until:", answer)

	for number = 1, 10 do
		if number % 2 == 1 then
			print("odd number:", number)
		end
	end
end

-- 4. TABLES: ARRAYS, DICTIONARIES, AND RECORDS
local function table_examples()
	heading("Tables")

	local fruits = { "apple", "banana", "mango" }
	fruits[4] = "pear"
	table.insert(fruits, "kiwi")
	table.remove(fruits, 2)
	print("array length:", #fruits)
	for index, fruit in ipairs(fruits) do
		print(index, fruit)
	end

	local person = {
		name = "Grace",
		age = 28,
		skills = { "math", "programming" },
	}
	person.city = "London"
	print(person.name, person.skills[1], person["city"])

	-- pairs visits key/value entries. Order is intentionally unspecified.
	for key, value in pairs(person) do
		print(key, value)
	end

	local nested = { config = { debug = true }, ["a key"] = 42 }
	print(nested.config.debug, nested["a key"])
	print("safe missing lookup:", person.address or "unknown")
end

-- 5. FUNCTIONS, MULTIPLE RETURNS, AND VARARGS
local function function_examples()
	heading("Functions")

	local function add(left, right)
		return left + right
	end
	print("named local function:", add(2, 3))

	local function min_max(values)
		local minimum, maximum = values[1], values[1]
		for index = 2, #values do
			minimum = math.min(minimum, values[index])
			maximum = math.max(maximum, values[index])
		end
		return minimum, maximum
	end
	local smallest, largest = min_max({ 8, 3, 11, 4 })
	print("multiple returns:", smallest, largest)

	local function sum(...)
		local total = 0
		for _, value in ipairs({ ... }) do
			total = total + value
		end
		return total
	end
	print("varargs:", sum(1, 2, 3, 4))

	local function apply(value, operation)
		return operation(value)
	end
	print("function as an argument:", apply(5, function(number)
		return number * number
	end))

	local function make_counter()
		local current = 0 -- captured by the returned closure
		return function()
			current = current + 1
			return current
		end
	end
	local counter = make_counter()
	print("closure:", counter(), counter(), counter())
end

-- 6. ITERATORS AND HIGHER-ORDER FUNCTIONS
local function iterator_examples()
	heading("Iterators")

	local function values(list)
		local index = 0
		return function()
			index = index + 1
			return list[index]
		end
	end
	for value in values({ "red", "green", "blue" }) do
		print("custom iterator:", value)
	end

	local numbers = { 1, 2, 3, 4, 5 }
	local doubled = {}
	for index, value in ipairs(numbers) do
		doubled[index] = value * 2
	end
	local found = {}
	for _, value in ipairs(numbers) do
		if value % 2 == 1 then
			table.insert(found, value)
		end
	end
	print("map/filter-style results:", table.concat(doubled, ","), table.concat(found, ","))
end

-- 7. MODULES AND THE GLOBAL ENVIRONMENT
local function module_examples()
	heading("Modules")

	-- A module is normally a separate file that returns a table:
	-- local math_tools = require("math_tools")
	-- print(math_tools.add(2, 3))
	--
	-- A minimal math_tools.lua would contain:
	-- local M = {}
	-- function M.add(a, b) return a + b end
	-- return M

	local local_value = "preferred"
	_G.lesson_global = "avoid globals when possible"
	print(local_value, lesson_global)
	_G.lesson_global = nil
end

-- 8. OBJECT-STYLE PROGRAMMING WITH METATABLES
local function object_examples()
	heading("Tables as objects")

	local Account = {}
	Account.__index = Account

	function Account.new(owner, balance)
		return setmetatable({ owner = owner, balance = balance or 0 }, Account)
	end

	function Account:deposit(amount)
		assert(amount > 0, "deposit must be positive")
		self.balance = self.balance + amount
	end

	function Account:withdraw(amount)
		assert(amount > 0 and amount <= self.balance, "invalid withdrawal")
		self.balance = self.balance - amount
	end

	function Account:summary()
		return string.format("%s has $%.2f", self.owner, self.balance)
	end

	local account = Account.new("Sam", 100)
	account:deposit(25) -- colon syntax passes account as self
	account:withdraw(10)
	print(account:summary())

	local vector = {}
	vector.__index = vector
	function vector.new(x, y)
		return setmetatable({ x = x, y = y }, vector)
	end
	function vector:__add(other)
		return vector.new(self.x + other.x, self.y + other.y)
	end
	function vector:__tostring()
		return "(" .. self.x .. ", " .. self.y .. ")"
	end
	print("metamethods:", vector.new(1, 2) + vector.new(3, 4))
end

-- 9. ERRORS, ASSERTIONS, AND PROTECTED CALLS
local function error_examples()
	heading("Errors")

	local function divide(left, right)
		assert(type(left) == "number", "left must be a number")
		assert(right ~= 0, "cannot divide by zero")
		return left / right
	end

	local ok, result = pcall(divide, 10, 0)
	print("pcall:", ok, result)

	local ok_with_message, value_or_error = xpcall(function()
		return divide("ten", 2)
	end, function(error_message)
		return "handled error: " .. tostring(error_message)
	end)
	print("xpcall:", ok_with_message, value_or_error)
end

-- 10. COROUTINES
local function coroutine_examples()
	heading("Coroutines")

	local producer = coroutine.create(function()
		for number = 1, 3 do
			coroutine.yield(number * number)
		end
	end)
	while coroutine.status(producer) ~= "dead" do
		local ok, value = coroutine.resume(producer)
		if ok and value then
			print("yielded:", value)
		end
	end
end

-- 11. STANDARD LIBRARY QUICK TOUR
local function standard_library_examples()
	heading("Standard library")

	print("math:", math.floor(3.9), math.ceil(3.1), math.abs(-7), math.sqrt(81))
	math.randomseed(os.time())
	print("random number:", math.random(1, 10))
	print("clock:", os.date("%Y-%m-%d"), os.clock())
	print("type checks:", type(12), type("hi"), type({}), type(function() end))
	print("table helpers:", table.concat({ "Lua", "rocks" }, " "))

	-- File I/O examples. Uncomment only when you want to create a file.
	-- local file = assert(io.open("notes.txt", "w"))
	-- file:write("Hello from Lua!\n")
	-- file:close()
	-- local file = assert(io.open("notes.txt", "r"))
	-- print(file:read("*a"))
	-- file:close()
end

-- 12. A SMALL PRACTICAL PROGRAM: TODO LIST
local function todo_example()
	heading("Practical example")

	local todos = {}
	local function add(text)
		table.insert(todos, { text = text, done = false })
	end
	local function complete(index)
		assert(todos[index], "todo does not exist")
		todos[index].done = true
	end
	local function print_all()
		for index, todo in ipairs(todos) do
			local mark = todo.done and "x" or " "
			print(string.format("[%s] %d. %s", mark, index, todo.text))
		end
	end

	add("Read the Lua manual")
	add("Write a small program")
	complete(1)
	print_all()
end

-- 13. SCRIPT-HOST / EXECUTOR-FRIENDLY PATTERNS
--
-- A "script executor" is simply a program that loads and runs your Lua code.
-- Different hosts expose different globals, so portable scripts should check
-- capabilities instead of assuming that a host-specific API exists.
local function script_host_examples()
	heading("Script host patterns")

	local host = _G
	local function has_function(path)
		local value = host
		for name in string.gmatch(path, "[^.]+") do
			if type(value) ~= "table" then
				return false
			end
			value = value[name]
		end
		return type(value) == "function"
	end

	local function capability_report()
		local capabilities = {
			print = has_function("print"),
			clock = type(os) == "table" and type(os.clock) == "function",
			file_io = type(io) == "table" and type(io.open) == "function",
			host_wait = has_function("task.wait"),
		}
		for name, available in pairs(capabilities) do
			print(name .. ":", available and "available" or "unavailable")
		end
		return capabilities
	end

	local function log(level, message)
		print(string.format("[%s] %s", level, message))
	end

	local function run_safely(label, callback)
		local started = os.clock()
		local ok, result = xpcall(callback, function(error_message)
			return debug and debug.traceback and debug.traceback(error_message) or tostring(error_message)
		end)
		if ok then
			log("INFO", label .. " finished in " .. string.format("%.4f", os.clock() - started) .. "s")
			return true, result
		end
		log("ERROR", label .. " failed: " .. tostring(result))
		return false, result
	end

	-- Cleanup functions are useful when the host supports connections, timers,
	-- or callbacks. Register the host's cleanup operation in this same style.
	local cleanup = {}
	local function on_cleanup(callback)
		assert(type(callback) == "function", "cleanup callback must be a function")
		table.insert(cleanup, callback)
	end
	local function cleanup_all()
		for index = #cleanup, 1, -1 do
			run_safely("cleanup " .. index, cleanup[index])
		end
		cleanup = {}
	end

	local function main(context)
		assert(type(context) == "table", "main expects a context table")
		local capabilities = capability_report()
		log("INFO", "script started for " .. context.name)
		if capabilities.host_wait then
			log("INFO", "the host provides task.wait; use it instead of a busy loop")
		end
		on_cleanup(function()
			log("INFO", "script cleanup complete")
		end)
		return { version = 1, capabilities = capabilities }
	end

	local ok, state = run_safely("main", function()
		return main({ name = "learning-demo" })
	end)
	if ok then
		print("returned state version:", state.version)
	end
	cleanup_all()

	-- Portable wait pattern. Never spin forever while waiting for a host API.
	local function wait(seconds)
		if has_function("task.wait") then
			return host.task.wait(seconds)
		end
		local target = os.clock() + seconds
		while os.clock() < target do
			-- This fallback is only for tiny demonstrations; a real host should
			-- provide a scheduler so the script does not block the whole process.
		end
	end
	wait(0.01)
end

-- Luau hosts may add syntax and libraries that standard Lua does not have.
-- Examples include typed declarations, task APIs, instances, and services.
-- Learn the host's official API and check each optional feature before using it.
-- Avoid relying on undocumented globals: they can change between host versions.

-- 14. EXERCISES
-- Try these yourself before looking up solutions:
-- 1. Write a function that returns whether a number is prime.
-- 2. Count how many times each word appears in a string using a table.
-- 3. Write reverse(list) without using table.sort.
-- 4. Add a remove(index) method to the todo list above.
-- 5. Create a Rectangle object with area() and perimeter() methods.
-- 6. Read a text file and print its longest line.
-- 7. Make a stack with push, pop, peek, and is_empty methods.
-- 8. Use string.gsub to turn "hello world" into "Hello World".
-- 9. Make a coroutine that yields one Fibonacci number at a time.
-- 10. Split this file into a module and a separate program that requires it.

if RUN_EXAMPLES then
	basics()
	string_examples()
	control_flow()
	table_examples()
	function_examples()
	iterator_examples()
	module_examples()
	object_examples()
	error_examples()
	coroutine_examples()
	standard_library_examples()
	todo_example()
	script_host_examples()
else
	print("Lua learning playground loaded.")
	print("Set RUN_EXAMPLES = true near the top to run every demonstration.")
end

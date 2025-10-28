# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Target executable name
TARGET = main

# Source files
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)

# Test executable name
TEST_TARGET = test

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJECTS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
# This assumes you have a test.cpp file with your test code
test: $(TEST_TARGET)
	@echo "Running tests..."
	./$(TEST_TARGET)

$(TEST_TARGET): test.cpp $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $(TEST_TARGET) test.cpp $(OBJECTS)
	@echo "Test executable built successfully"

# Alternative test target if no test.cpp exists
test-alt:
	@echo "No tests found or tests not implemented yet"

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET) $(TEST_TARGET)

# Phony targets
.PHONY: build test clean test-alt
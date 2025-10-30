# Makefile for C++ project

# Executable name variable
EXECUTABLE_NAME = main

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Directories
SRCDIR = src
OBJDIR = obj
BINDIR = bin
TESTDIR = test

# Source files (adjust these based on your project)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/$(EXECUTABLE_NAME)
TEST_TARGET = $(BINDIR)/test

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)

$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(OBJECTS) -o $@

$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

# Test target
.PHONY: test
test: $(TEST_TARGET)
	./$(TEST_TARGET)

$(TEST_TARGET): $(OBJDIR)/test.o $(OBJECTS) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $(OBJDIR)/test.o $(OBJECTS) -o $@

# Clean target
.PHONY: clean
clean:
	rm -rf $(OBJDIR) $(BINDIR)

# Install dependencies (if needed)
.PHONY: install-deps
install-deps:
	# Add commands to install dependencies here if needed

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build  - Compile the project"
	@echo "  test   - Run tests"
	@echo "  clean  - Remove generated files"
	@echo "  all    - Build the project (default)"
	@echo "  save-executable-name  - Save executable name to a random file"
	@echo "  help   - Show this help message"

# Save executable name to random file
.PHONY: save-executable-name
save-executable-name:
	@mkdir -p random_files
	@random_file=random_files/exec_name_$$(date +%s)_$$$$.txt; \
	echo "$(EXECUTABLE_NAME)" > $$random_file; \
	echo "Executable name '$(EXECUTABLE_NAME)' saved to $$random_file"
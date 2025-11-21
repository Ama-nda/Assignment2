# Define the C compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -std=c99

# Define all final executables (targets) based on your files
TARGETS = process_creation linker_test loader_test

# Define the source files for the multi-file compilation (Linker Test)
LINKER_OBJECTS = file1.c file2.c

# =================================================================
# 1. DEFAULT TARGET: Builds all executables
# Running 'make' will compile everything listed in $(TARGETS)
# =================================================================
all: $(TARGETS)

# Rule for EXERCISE 1 (Process Creation)
process_creation: process_creation.c
	$(CC) $(CFLAGS) $< -o $@

# Rule for EXERCISE 5 (Role of the Linker - Multi-file compilation)
# Compiles file1.c and file2.c together into one executable
linker_test: $(LINKER_OBJECTS)
	$(CC) $(CFLAGS) $(LINKER_OBJECTS) -o $@
	@echo "Linker Test: Successfully compiled file1.c and file2.c together into '$@'." 

# Rule for EXERCISE 6 (Role of the Loader - Simple Program)
loader_test: Simple_Program.c
	$(CC) $(CFLAGS) $< -o $@
	@echo "Loader Test: Successfully compiled Simple_Program.c into '$@'."

# =================================================================
# 2. RUN TARGET: Executes all compiled programs
# Running 'make run' will execute all three examples
# =================================================================
run: $(TARGETS)
	@echo "\n=========================================================="
	@echo "--- RUNNING EXERCISE 1: PROCESS CREATION ---"
	@echo "=========================================================="
	./process_creation
	@echo "\n=========================================================="
	@echo "--- RUNNING EXERCISE 5: LINKER TEST ---"
	@echo "=========================================================="
	./linker_test
	@echo "\n=========================================================="
	@echo "--- RUNNING EXERCISE 6: LOADER TEST ---"
	@echo "=========================================================="
	./loader_test
	
# =================================================================
# 3. CLEAN TARGET: Removes all generated files
# =================================================================
clean:
	rm -f $(TARGETS) *.o
	@echo "Cleaned up all generated executables."

# Define variable for executable name
EXECUTABLE_NAME = my_program

# Generate random filename
RANDOM_FILE = $(shell mktemp --suffix=.txt)

# Default target
all:
	@echo "Executable name is: $(EXECUTABLE_NAME)"

# Target to save executable name to random file
save-executable:
	@echo $(EXECUTABLE_NAME) > $(RANDOM_FILE)
	@echo "Saved executable name to random file: $(RANDOM_FILE)"

# Alternative target with more control over the random filename format
save-executable-alt:
	@RANDOM_NAME=$$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 10 | head -n 1); \
	echo $(EXECUTABLE_NAME) > $$RANDOM_NAME.txt; \
	echo "Saved executable name to random file: $$RANDOM_NAME.txt"
# Detect OS
UNAME_S := $(shell uname -s)

# Directories
# src directory and subdirectories (find command, works on windows with msys/mingw
# path for them must be higher than the window system32 path)
SRC_DIR = src

# tests directory
TEST_DIR = tests

# output directory for object files
OUT_DIR = out

# build directory for final binaries
BUILD_DIR = build

# The include/ subdirectories are hardcoded into the source files
INCLUDE_DIR = include

# lib directory
LIB_DIR = lib

# All possible sanitizers, as far as I searched:
#-fsanitize=address
#-fsanitize=leak
#-fsanitize=undefined
#-fsanitize=memory
#-fsanitize=thread
#-fsanitize=integer  # Integer overflow
#-fsanitize=null  # Null pointer dereference
#-fsanitize=return  # Non-void function returns without value
#-fsanitize=signed-integer-overflow  # Signed integer overflow
#-fsanitize=bounds  # Array bounds violations
#-fsanitize=alignment  # Misaligned pointers
#-fsanitize=object-size  # Out of bounds accesses
#-fsanitize=float-divide-by-zero  # Floating point division by zero
#-fsanitize=float-cast-overflow  # Floating point conversion overflow
#-fsanitize=nonnull-attribute  # Violations of nonnull attributes
#-fsanitize=vla-bound  # Variable length array bound violations

# Compiler and linker flags per OS
ifeq ($(UNAME_S),Linux)
	CC = clang++
	SAN_FLAGS = -fsanitize=address,undefined -fno-omit-frame-pointer
	BASE_LDFLAGS = \
		$(LIB_DIR)/linuxlibraylib.a \
		-lm -lpthread -ldl \
		-lX11 -lXrandr -lXinerama -lXi -lXxf86vm -lXcursor -lXext -lz
else
	CC = g++
	SAN_FLAGS =
	BASE_LDFLAGS = -L$(LIB_DIR) -lraylib -lopengl32 -lwinmm -lgdi32 -luser32 -lws2_32 -ladvapi32
endif

# Automatically find all source files with find command, maybe not cross-platform?
SRC_FILES = $(shell find $(SRC_DIR) -name "*.cpp")

# Transform source file paths to flat object file paths in out/
# Object files for main application (all src files)
MAIN_OUT_FILES = $(addprefix $(OUT_DIR)/,$(notdir $(SRC_FILES:.cpp=.o)))

# Compiler flags
RELEASE_CFLAGS = -O3 -Wall -Wextra -Wpedantic -Werror -std=c++11 -fno-sanitize=all
DEBUG_CFLAGS = -g3 -O0 -std=c++11 -Wpedantic -Wall -Wextra -Werror -Wshadow -Wconversion -Wcast-qual -Wformat -Wnull-dereference -Wno-switch-default -fno-sanitize=all
SANITIZER_CFLAGS = $(DEBUG_CFLAGS) $(SAN_FLAGS)

# More possible warnings for clang:
#-ferror-limit=0 -Weverything

# Some warnings that are not really errors:
#-Wno-padded -Wno-reserved-macro-identifier -Wno-declaration-after-statement -Wno-unsafe-buffer-usage
#-Wno-bad-function-cast -Wno-reserved-identifier -Wno-float-equal -Wno-vla -Wno-pre-c11-compat

# Linker flags
RELEASE_LDFLAGS = $(BASE_LDFLAGS)
DEBUG_LDFLAGS = $(BASE_LDFLAGS)
SANITIZER_LDFLAGS = $(BASE_LDFLAGS) $(SAN_FLAGS)

INCLUDE_FLAGS = -I$(INCLUDE_DIR)

# Binary names with build type suffix
ifeq ($(UNAME_S),Linux)
	RELEASE_MAIN_TARGET = $(BUILD_DIR)/main-release.out
	DEBUG_MAIN_TARGET = $(BUILD_DIR)/main-debug.out
	SANITIZER_MAIN_TARGET = $(BUILD_DIR)/main-sanitizer.out
else
	RELEASE_MAIN_TARGET = $(BUILD_DIR)/main-release.exe
	DEBUG_MAIN_TARGET = $(BUILD_DIR)/main-debug.exe
	SANITIZER_MAIN_TARGET = $(BUILD_DIR)/main-sanitizer.exe
endif

# Set default target to debug
.DEFAULT_GOAL := debug

# Build release version
release: CFLAGS = $(RELEASE_CFLAGS)
release: LDFLAGS = $(RELEASE_LDFLAGS)
release: $(BUILD_DIR) $(RELEASE_MAIN_TARGET)

# Build debug version
debug: CFLAGS = $(DEBUG_CFLAGS)
debug: LDFLAGS = $(DEBUG_LDFLAGS)
debug: $(BUILD_DIR) $(DEBUG_MAIN_TARGET)
# Build sanitizer version
san: CFLAGS = $(SANITIZER_CFLAGS)
san: LDFLAGS = $(SANITIZER_LDFLAGS)
san: $(BUILD_DIR) $(SANITIZER_MAIN_TARGET)

# Build debug and run app
run: debug
	./$(DEBUG_MAIN_TARGET)

# Build sanitizer and run app
run-san: san
	./$(SANITIZER_MAIN_TARGET)

# Clean, build release and run app
app:
	$(MAKE) clean
	$(MAKE) release
	./$(RELEASE_MAIN_TARGET)

# Clean up build artifacts
clean:
	rm -rf $(OUT_DIR)/*.o $(BUILD_DIR)/*

# Delete only .o files
del-obj:
	rm -rf $(OUT_DIR)/*.o

.PHONY: release debug san run run-san app clean del-obj

# Build main application targets
$(RELEASE_MAIN_TARGET): $(MAIN_OUT_FILES)
	$(CC) $^ -o $@ $(LDFLAGS)

$(DEBUG_MAIN_TARGET): $(MAIN_OUT_FILES)
	$(CC) $^ -o $@ $(LDFLAGS)

$(SANITIZER_MAIN_TARGET): $(MAIN_OUT_FILES)
	$(CC) $^ -o $@ $(LDFLAGS)

# Rules to compile source files from various locations into flat out directory

# For files directly in src/
$(OUT_DIR)/%.o: $(SRC_DIR)/%.cpp
	$(CC) $(CFLAGS) $(INCLUDE_FLAGS) -c $< -o $@

# For files in src/subdir/
$(OUT_DIR)/%.o: $(SRC_DIR)/*/%.cpp
	$(CC) $(CFLAGS) $(INCLUDE_FLAGS) -c $< -o $@

# For files in src/subdir/subsubdir/
$(OUT_DIR)/%.o: $(SRC_DIR)/*/*/%.cpp
	$(CC) $(CFLAGS) $(INCLUDE_FLAGS) -c $< -o $@

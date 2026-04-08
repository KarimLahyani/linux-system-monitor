# ==============================================================================
# CS350 Real-Time System Monitoring Project - Build System
# ==============================================================================
#
# A preemptive priority scheduler with live system monitoring for Linux.
# Features real-time metrics, GTK3 GUI, and starvation detection.
#
# ==============================================================================

# ==============================================================================
#                             COMPILER SETTINGS
# ==============================================================================

CC              = gcc
CFLAGS_BASE     = -Wall -Wextra -Wpedantic -std=c11 -pthread -D_GNU_SOURCE
CFLAGS_DEBUG    = $(CFLAGS_BASE) -g -O0 -DDEBUG
CFLAGS_RELEASE  = $(CFLAGS_BASE) -O2

# Default to release build
CFLAGS          = $(CFLAGS_RELEASE)

# GTK3 flags (only used for GUI target)
GTK_FLAGS       = $(shell pkg-config --cflags --libs gtk+-3.0 2>/dev/null)

# ==============================================================================
#                             DIRECTORY SETTINGS
# ==============================================================================

BUILD_DIR       = build
LOGS_DIR        = logs
CONFIG_DIR      = config
SRC_DIR         = src

# ==============================================================================
#                             FILE SETTINGS
# ==============================================================================

SRC_ANALYZE     = $(SRC_DIR)/analyze.c
SRC_REPORT      = $(SRC_DIR)/report_generator.c
SRC_GTK_GUI     = $(SRC_DIR)/gtk_gui.c

OUT_ANALYZE     = $(BUILD_DIR)/analyze
OUT_REPORT      = $(BUILD_DIR)/report_generator
OUT_GTK_GUI     = $(BUILD_DIR)/gtk_gui

# ==============================================================================
#                             PLATFORM COMMANDS
# ==============================================================================

RM              = rm -rf
MKDIR           = mkdir -p

# ==============================================================================
#                             BUILD TARGETS
# ==============================================================================

.PHONY: all clean clean-logs reset help debug gui run setup check-gtk report

# Default target
all: setup $(OUT_ANALYZE) $(OUT_REPORT)
	@echo ""
	@echo "╔═══════════════════════════════════════════════════════════════╗"
	@echo "║  BUILD COMPLETE                                               ║"
	@echo "╚═══════════════════════════════════════════════════════════════╝"
	@echo ""

# Create required directories
setup:
	@$(MKDIR) $(BUILD_DIR)
	@$(MKDIR) $(LOGS_DIR)
	@$(MKDIR) $(CONFIG_DIR)

# ==============================================================================
#                          COMPONENT BUILD RULES
# ==============================================================================

$(OUT_ANALYZE): $(SRC_ANALYZE) | setup
	@echo "  [CC] analyze.c"
	@$(CC) $(CFLAGS) $< -o $@

$(OUT_REPORT): $(SRC_REPORT) | setup
	@echo "  [CC] report_generator.c"
	@$(CC) $(CFLAGS) $< -o $@

$(OUT_GTK_GUI): $(SRC_GTK_GUI) | setup check-gtk
	@echo "  [CC] gtk_gui.c (GTK3)"
	@$(CC) $(CFLAGS) $< -o $@ $(GTK_FLAGS)

# ==============================================================================
#                           GTK CHECK
# ==============================================================================

check-gtk:
	@pkg-config --exists gtk+-3.0 2>/dev/null || \
		(echo "ERROR: GTK3 not found. Install with: sudo apt install libgtk-3-dev" && exit 1)

# ==============================================================================
#                           CONVENIENCE TARGETS
# ==============================================================================

gui: $(OUT_GTK_GUI)
	@echo "Launching GTK3 System Monitor..."
	@$(OUT_GTK_GUI)

analyze: $(OUT_ANALYZE)
	@$(OUT_ANALYZE)

report: $(OUT_REPORT)
	@$(OUT_REPORT) $(LOGS_DIR)/system_report.html

# ==============================================================================
#                           DEBUG BUILD
# ==============================================================================

debug: CFLAGS = $(CFLAGS_DEBUG)
debug: clean all
	@echo "Debug build complete"

# ==============================================================================
#                           CLEANUP
# ==============================================================================

clean:
	@echo "Cleaning build directory..."
	@$(RM) $(BUILD_DIR)

clean-logs:
	@echo "Cleaning logs..."
	@$(RM) $(LOGS_DIR)/*.log $(LOGS_DIR)/*.html

reset: clean clean-logs
	@echo "Full reset complete"

# ==============================================================================
#                             HELP
# ==============================================================================

help:
	@echo ""
	@echo "╔═══════════════════════════════════════════════════════════════╗"
	@echo "║  CS350 REAL-TIME SYSTEM MONITOR                                ║"
	@echo "╚═══════════════════════════════════════════════════════════════╝"
	@echo ""
	@echo "  make all        Build core components"
	@echo "  make gui        Build and run GTK GUI"
	@echo "  make analyze    Run analyzer"
	@echo "  make report     Generate HTML/PDF report"
	@echo "  make debug      Debug build"
	@echo "  make clean      Remove build artifacts"
	@echo "  make clean-logs Remove logs"
	@echo ""


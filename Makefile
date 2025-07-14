# Email Server Demo Makefile

# Variables
GREENMAIL_JAR = greenmail-standalone-2.1.4.jar
GREENMAIL_PID = .greenmail.pid
GREENMAIL_URL = https://repo1.maven.org/maven2/com/icegreen/greenmail/2.1.4/greenmail-2.1.4.jar

# Default target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  download  - Download GreenMail JAR file"
	@echo "  start     - Start GreenMail server in background"
	@echo "  stop      - Stop GreenMail server"
	@echo "  restart   - Restart GreenMail server"
	@echo "  status    - Check if GreenMail is running"
	@echo "  add       - Add test emails using add_email.py"
	@echo "  check     - Check emails using check_imap.py"
	@echo "  test      - Full test cycle (start, add emails, check, stop)"
	@echo "  clean     - Stop server and clean up"

# Download GreenMail JAR file
.PHONY: download
download:
	@if [ -f $(GREENMAIL_JAR) ]; then \
		echo "$(GREENMAIL_JAR) already exists"; \
	else \
		echo "Downloading GreenMail JAR..."; \
		curl -L -o $(GREENMAIL_JAR) $(GREENMAIL_URL); \
		echo "Downloaded $(GREENMAIL_JAR)"; \
	fi

# Start GreenMail server in background
.PHONY: start
start:
	@if [ -f $(GREENMAIL_PID) ] && kill -0 `cat $(GREENMAIL_PID)` 2>/dev/null; then \
		echo "GreenMail is already running (PID: `cat $(GREENMAIL_PID)`)"; \
	else \
		echo "Starting GreenMail server..."; \
		java -Dgreenmail.setup.test.all -Dgreenmail.auth.disabled -jar $(GREENMAIL_JAR) & \
		echo $$! > $(GREENMAIL_PID); \
		sleep 2; \
		echo "GreenMail started on ports: SMTP=3025, IMAP=3143"; \
	fi

# Stop GreenMail server
.PHONY: stop
stop:
	@if [ -f $(GREENMAIL_PID) ]; then \
		if kill -0 `cat $(GREENMAIL_PID)` 2>/dev/null; then \
			echo "Stopping GreenMail server..."; \
			kill `cat $(GREENMAIL_PID)`; \
			rm -f $(GREENMAIL_PID); \
			echo "GreenMail stopped"; \
		else \
			echo "GreenMail was not running"; \
			rm -f $(GREENMAIL_PID); \
		fi; \
	else \
		echo "No PID file found, GreenMail may not be running"; \
	fi

# Restart server
.PHONY: restart
restart: stop start

# Check server status
.PHONY: status
status:
	@if [ -f $(GREENMAIL_PID) ] && kill -0 `cat $(GREENMAIL_PID)` 2>/dev/null; then \
		echo "GreenMail is running (PID: `cat $(GREENMAIL_PID)`)"; \
		echo "SMTP: localhost:3025"; \
		echo "IMAP: localhost:3143"; \
	else \
		echo "GreenMail is not running"; \
	fi

# Add test emails
.PHONY: add
add:
	@echo "Adding test emails..."
	@python3 add_email.py

# Check emails via IMAP
.PHONY: check
check:
	@echo "Checking emails via IMAP..."
	@python3 check_imap.py

# Full test cycle
.PHONY: test
test: start
	@echo "Waiting for server to fully start..."
	@sleep 3
	@$(MAKE) --no-print-directory add
	@echo "Waiting a moment for emails to be processed..."
	@sleep 1
	@$(MAKE) --no-print-directory check
	@$(MAKE) --no-print-directory stop

# Clean up
.PHONY: clean
clean: stop
	@echo "Cleaning up..."
	@rm -f $(GREENMAIL_PID)

# Quick development cycle
.PHONY: dev
dev:
	@$(MAKE) --no-print-directory add
	@$(MAKE) --no-print-directory check

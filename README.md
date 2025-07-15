# Email Server Demo

Basic email test server for local dev purposes. Supports SMTP, IMAP, POP3 protocols. Makefile for simple interface.

Uses GreenMail standalone server with Python clients for testing email workflows.

Emails are sent to `testuser@example.com`. Password doesn't matter.

Server ports:

- SMTP: `3025`
- SMTPS: `3465`
- IMAP: `3143`
- IMAPS: `3993`
- POP3: `3110`
- POP3S: `3995`
- API: `8080`

## Quick Start

```bash
make start     # Start server in background
make stop      # Stop server
make restart   # Restart server
make status    # Check if server is running
make add       # Add test emails
make check     # Check email count
make test      # Full test cycle (start, add emails, check, stop)
make clean     # Stop server and clean up
make help      # Show all commands
```

## Requirements

- Java (for GreenMail)
- Python 3
- Make

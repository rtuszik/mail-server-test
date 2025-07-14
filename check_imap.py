import imaplib


mail = imaplib.IMAP4("localhost", 3143)
mail.login(
    "testuser@example.com", "anything"
)  # Password doesn't matter with auth.disabled
mail.select("INBOX")
typ, data = mail.search(None, "ALL")

print(f"Found {len(data[0].split())} emails")

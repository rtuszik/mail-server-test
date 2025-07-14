import smtplib
from email.mime.text import MIMEText

# List of test emails to send
emails = [
    {
        "from": "alice@company.com",
        "subject": "Project Update - Q4 Release",
        "body": "Hey team,\n\nThe Q4 release is on track. We've completed 85% of the features and are moving into testing phase next week.\n\nKey highlights:\n- User authentication system complete\n- API endpoints finalized\n- Mobile app UI ready for review\n\nLet me know if you have any questions.\n\nBest,\nAlice",
    },
    {
        "from": "noreply@newsletter.tech",
        "subject": "Weekly Tech Digest - AI Breakthroughs",
        "body": "This week in technology:\n\n• New LLM model achieves 95% accuracy on coding tasks\n• Quantum computing breakthrough at MIT\n• Open source project of the week: fast-email-parser\n• Security alert: Update your dependencies\n\nRead more at newsletter.tech\n\nUnsubscribe: newsletter.tech/unsub",
    },
    {
        "from": "bob@startup.io",
        "subject": "Re: Coffee chat tomorrow?",
        "body": "Hey!\n\nAbsolutely, let's do 3pm at the usual spot. I have some exciting updates about the new product launch.\n\nAlso bringing those design mockups you wanted to see.\n\nSee you tomorrow!\nBob\n\nP.S. - Don't forget your laptop, we might want to look at some code together.",
    },
    {
        "from": "system@monitoring.dev",
        "subject": "ALERT: High Memory Usage on prod-server-01",
        "body": "ALERT DETAILS:\n\nServer: prod-server-01\nMetric: Memory Usage\nCurrent: 89.5%\nThreshold: 85%\nTime: 2024-01-15 14:32:07 UTC\n\nRECOMMENDED ACTIONS:\n1. Check application logs for memory leaks\n2. Restart services if necessary\n3. Scale horizontally if load is legitimate\n\nDashboard: https://monitoring.dev/dashboard\n\nThis is an automated message.",
    },
    {
        "from": "sarah@client.org",
        "subject": "Invoice #INV-2024-001 - Payment Processed",
        "body": "Dear Development Team,\n\nThis email confirms that payment for Invoice #INV-2024-001 has been processed successfully.\n\nInvoice Details:\n- Amount: $4,250.00\n- Services: API Development & Integration\n- Period: January 1-15, 2024\n- Payment Method: Bank Transfer\n\nThank you for your excellent work on the project. Looking forward to the next milestone.\n\nBest regards,\nSarah Wilson\nClient Relations Manager",
    },
]

smtp = smtplib.SMTP("localhost", 3025)

for email_data in emails:
    msg = MIMEText(email_data["body"])
    msg["Subject"] = email_data["subject"]
    msg["From"] = email_data["from"]
    msg["To"] = "testuser@example.com"
    smtp.send_message(msg)
    print(f"Sent: {email_data['subject']}")

smtp.quit()
print(f"\nSent {len(emails)} emails to testuser@example.com")

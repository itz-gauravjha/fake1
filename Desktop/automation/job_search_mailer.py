import requests
from bs4 import BeautifulSoup
import smtplib
from email.mime.text import MIMEText
from datetime import datetime
import feedparser

# --- CONFIG ---
EMAIL_SENDER = 'gauravkumar.it@zohomail.in'
EMAIL_PASSWORD = 'JhaGaurav7564@'
EMAIL_RECEIVER = 'gauravkumar.it@zohomail.in'
SUBJECT = "Daily Job Alerts - 30-10-2025 (10:00 PM)"


SEARCH_TERMS = [
    "Software Engineer site:linkedin.com/jobs",
    "Android Developer site:linkedin.com/jobs",
    "Software Developer site:indeed.com",
    "Software Engineer site:glassdoor.com big tech startup"
]

def fetch_jobs():
    job_titles = []
    rss_feeds = [
        "https://www.indeed.com/rss?q=software+engineer",
        "https://www.indeed.com/rss?q=android+developer",
        "https://www.indeed.com/rss?q=software+developer",
        "https://remoteok.com/rss",  # startup / remote tech jobs
    ]

    for feed_url in rss_feeds:
        feed = feedparser.parse(feed_url)
        for entry in feed.entries[:5]:  # top 5 jobs per feed
            title = entry.title
            link = entry.link
            job_titles.append(f"{title}\n{link}\n")

    # remove duplicates while preserving order
    seen = set()
    unique_jobs = []
    for job in job_titles:
        if job not in seen:
            seen.add(job)
            unique_jobs.append(job)

    return unique_jobs


def send_email(job_links):
    body = "Here are today's latest job postings:\n\n"
    body += "\n".join(job_links[:15]) or "No new jobs found."
    msg = MIMEText(body)
    msg["Subject"] = SUBJECT
    msg["From"] = EMAIL_SENDER
    msg["To"] = EMAIL_RECEIVER

    with smtplib.SMTP_SSL("smtp.zoho.in", 465) as server:
        server.login(EMAIL_SENDER, EMAIL_PASSWORD)
        server.sendmail(EMAIL_SENDER, EMAIL_RECEIVER, msg.as_string())

def main():
    jobs = fetch_jobs()
    send_email(jobs)
    print(f"Sent {len(jobs)} job results to {EMAIL_RECEIVER}")

if __name__ == "__main__":
    main()

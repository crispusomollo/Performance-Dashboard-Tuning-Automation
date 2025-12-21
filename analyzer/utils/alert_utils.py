import smtplib
from email.mime.text import MIMEText

def send_email(subject, body, smtp_cfg):
    msg = MIMEText(body)
    msg['Subject'] = subject
    msg['From'] = smtp_cfg['SMTP_USER']
    msg['To'] = smtp_cfg['ADMIN_EMAIL']
    try:
        s = smtplib.SMTP(smtp_cfg['SMTP_SERVER'], int(smtp_cfg['SMTP_PORT']))
        s.starttls()
        s.login(smtp_cfg['SMTP_USER'], smtp_cfg['SMTP_PASS'])
        s.send_message(msg)
        s.quit()
        return True
    except Exception as e:
        print("Failed sending email:", e)
        return False


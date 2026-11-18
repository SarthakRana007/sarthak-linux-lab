# Lab 4: auth.log format (SSH failed logins)

Log file: /var/log/auth.log (needs sudo)
Logs rotate: older data moves to auth.log.1, then auth.log.2.gz etc.

## Line layout
<timestamp> <server name> <program>[<PID>]: <message>
- Timestamp is one word (no spaces), e.g. 2026-11-18T11:24:37.425709-05:00
- Program for login attempts: sshd-session
- PID links all lines from the same login attempt

## Kinds of failure lines

### 1. User doesn't exist (two lines per attempt)
Invalid user john from 192.168.56.11 port 56356
Connection closed by invalid user john 192.168.56.11 port 56356 [preauth]

### 2. User exists, login failed (one line per attempt)
Connection closed by authenticating user rana 192.168.56.11 port 39204 [preauth]

## Which line to count (A)
"Invalid user ..." only appears for users that don't exist.
"Connection closed by ... [preauth]" appears ONCE per attempt for BOTH kinds.
→ Count only the "Connection closed by" lines, so no attempt is counted twice.

## Where things are (B), by word number
Example: ... Connection closed by invalid user helen 192.168.56.11 port 53058 [preauth]

| # | Word | Meaning |
|---|---|---|
| 1 | 2026-11-18T11:24:14... | timestamp |
| 2 | Thakur | server name |
| 3 | sshd-session[4876]: | program[PID] |
| 4–6 | Connection closed by | |
| 7 | invalid / authenticating | kind of failure |
| 8 | user | |
| 9 | helen | USERNAME |
| 10 | 192.168.56.11 | IP |
| 11–12 | port 53058 | client's port |
| 13 | [preauth] | closed before login finished |

Same positions in both kinds: username = word 9, IP = word 10.
(The "Invalid user" line has different positions, another reason to skip it.)

## Words that mean "failed" (C)
- Success looks like: Accepted publickey for rana from <IP> port <N> ssh2 ...
- Failure lines contain "Connection closed by" AND end with "[preauth]".
  [preauth] = the connection ended BEFORE authentication succeeded.
- Safer match: "Connection closed by (invalid|authenticating) user",
  so lines with no username (e.g. port scans) don't break word 9 / word 10.

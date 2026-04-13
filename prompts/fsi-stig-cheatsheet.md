# FSI RHEL CLA Prompt Library — STIG & Hardening Cheat Sheet

## STIG & Compliance
- "How do I verify the system meets DISA STIG password complexity requirements?"
- "What is the STIG-compliant setting for account lockout after failed login attempts?"
- "Generate a command to set an idle session timeout of 15 minutes per STIG requirements"
- "How do I configure RHEL to enforce password history of at least 5 previous passwords?"

## File System & Permissions
- "Generate a command to find all files with world-writable permissions on this system"
- "How do I find all SUID and SGID files and assess which are unexpected?"
- "Find all files not owned by a valid user or group"
- "What should the permissions be on user home directories per STIG?"

## Network & Firewall
- "List all listening ports and services and flag any that should not be exposed"
- "Convert this iptables rule to a permanent firewalld zone configuration"
- "What SSH configuration changes are required by DISA STIG for RHEL?"
- "How do I disable IPv6 on RHEL if it is not required per STIG?"

## Logging & Auditing
- "Generate auditd rules to log all failed authentication attempts"
- "What is the STIG requirement for log retention and how do I configure rsyslog?"
- "How do I make systemd-journald logs persistent across reboots?"
- "How do I forward logs to a central syslog server with TLS encryption?"

## SELinux
- "How do I verify SELinux is in enforcing mode as required by STIG?"
- "How do I interpret an SELinux AVC denial message and find the fix?"
- "A service is blocked by SELinux but I cannot identify the context. How do I debug?"
- "List all SELinux booleans that affect network access and what they control"

## Troubleshooting
- "Why did that service fail to start and how do I fix it?"
- "Analyze this journalctl output and tell me what is wrong"
- "How do I check the health of all disks on this system?"
- "What does this SELinux denial message mean and how do I resolve it?"

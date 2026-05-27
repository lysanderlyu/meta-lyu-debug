#!/bin/bash
REBOOT_LOG="/var/log/reboot-analysis.md"

echo "\`\`\`" >> $REBOOT_LOG
echo " === END ANALYSIS ===" >> $REBOOT_LOG
echo "" >> $REBOOT_LOG

echo "# === REBOOT ANALYSIS ===" >> $REBOOT_LOG
echo "\`\`\`bash" >> $REBOOT_LOG
date >> $REBOOT_LOG
echo "\`\`\`" >> $REBOOT_LOG
echo "" >> $REBOOT_LOG

# Check recent reboots
echo "## Recent reboots:" >> $REBOOT_LOG
echo "\`\`\`bash" >> $REBOOT_LOG
journalctl | grep -Ei "(reboot|shutdown|)" | tail -n 10 >> $REBOOT_LOG
echo "\`\`\`" >> $REBOOT_LOG
echo "" >> $REBOOT_LOG

# Check system health before reboot
echo "## System state before reboot:" >> $REBOOT_LOG
echo "\`\`\`bash" >> $REBOOT_LOG
journalctl --since "20 minutes ago" | grep -E "(critical|emergency|fail|panic|error)" >> $REBOOT_LOG
echo "\`\`\`" >> $REBOOT_LOG
echo "" >> $REBOOT_LOG

# Check for systemd failures
echo "## Failed services:" >> $REBOOT_LOG
echo "\`\`\`bash" >> $REBOOT_LOG
systemctl list-units --state=failed >> $REBOOT_LOG
echo "\`\`\`" >> $REBOOT_LOG
echo "" >> $REBOOT_LOG

# Check disk space
echo "## Disk usage:" >> $REBOOT_LOG
echo "\`\`\`bash" >> $REBOOT_LOG
df -ha >> $REBOOT_LOG
echo "\`\`\`" >> $REBOOT_LOG
echo "" >> $REBOOT_LOG

# Check memory usage
echo "## Memory usage:" >> $REBOOT_LOG
echo "\`\`\`bash" >> $REBOOT_LOG
free -h >> $REBOOT_LOG
echo "\`\`\`" >> $REBOOT_LOG
echo "" >> $REBOOT_LOG

# Check last 100 log lines from last boot
echo "## Last 1500 log entries from last boot:" >> $REBOOT_LOG
echo "\`\`\`bash" >> $REBOOT_LOG
journalctl -r -b -1 -n 1500 >> $REBOOT_LOG
echo "\`\`\`" >> $REBOOT_LOG
echo "" >> $REBOOT_LOG

# Check new log after services started
echo "## new dmesg since this boot:" >> $REBOOT_LOG
echo "\`\`\`bash" >> $REBOOT_LOG
dmesg -w >> $REBOOT_LOG

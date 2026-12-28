
import os

log_file = "application.log"

error_count = 0
warning_count = 0

if not os.path.exists(log_file):
    print("Log file not found")
    exit()

with open(log_file, "r") as file:

    for line in file:

        if "ERROR" in line:
            error_count += 1
            print("ERROR:", line.strip())

        elif "WARNING" in line:
            warning_count += 1
            print("WARNING:", line.strip())

print("\n===== LOG SUMMARY =====")
print("Total Errors:", error_count)
print("Total Warnings:", warning_count)
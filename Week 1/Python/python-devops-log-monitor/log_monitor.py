
import os
from datetime import datetime

# Input and output files
log_file = "application.log"
error_report = "error_report.txt"
summary_file = "monitoring_summary.txt"

# Initialize counters
info_count = 0
warning_count = 0
error_count = 0
critical_count = 0

error_messages = []

print("Starting Application Log Monitoring...")

try:

    # Check whether log file exists
    if not os.path.exists(log_file):
        raise FileNotFoundError("Application log file not found")

    # Open and read application log
    with open(log_file, "r") as file:

        for line in file:

            line = line.strip()

            if " INFO " in line:
                info_count += 1

            elif " WARNING " in line:
                warning_count += 1

            elif " ERROR " in line:
                error_count += 1
                error_messages.append(line)

            elif " CRITICAL " in line:
                critical_count += 1
                error_messages.append(line)

    # Generate timestamp
    current_time = datetime.now().strftime("%Y-%m-%d %H:%M:%S")

    # Generate separate error report
    with open(error_report, "w") as file:

        file.write("APPLICATION ERROR REPORT\n")
        file.write("========================\n")
        file.write(f"Generated: {current_time}\n\n")

        for message in error_messages:
            file.write(message + "\n")

    # Display summary
    print("\n===== LOG MONITORING SUMMARY =====")

    print("INFO Messages:", info_count)
    print("WARNING Messages:", warning_count)
    print("ERROR Messages:", error_count)
    print("CRITICAL Messages:", critical_count)

    # Append monitoring history
    with open(summary_file, "a") as file:

        file.write(
            f"{current_time} | "
            f"INFO={info_count} | "
            f"WARNING={warning_count} | "
            f"ERROR={error_count} | "
            f"CRITICAL={critical_count}\n"
        )

    print("\nError report generated:", error_report)
    print("Monitoring history updated:", summary_file)

    # Alert based on error count
    if error_count > 0 or critical_count > 0:
        print("\nALERT: Application issues detected!")

    else:
        print("\nApplication logs are healthy")

except FileNotFoundError as error:

    print("FILE ERROR:", error)

except PermissionError:

    print("ERROR: Permission denied while accessing files")

except OSError as error:

    print("FILE SYSTEM ERROR:", error)

print("\nLog monitoring completed.")
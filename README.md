#ARIES_DEVKIT

A collection of Bash utility scripts for setting up and inspecting development environments.
aries_devkit provides two shell scripts to help robotics developers quickly verify their system environment and inspect Git repositories.


Scripts:

1.scripts/setup_check.sh

Performs a full system health check:
-Prints hostname, current user, OS version, and date
-Checks whether git, python3, pip3, and ros2 are installed
-Reports available disk space and warns if it falls below 5 GB

Run:

chmod +x scripts/setup_check.sh   # only needed once

./scripts/setup_check.sh


2.scripts/git_summary.sh

Prints a summary of any Git repository:
=Accepts a path as an argument (defaults to current directory if none given)
=Validates that a .git/ folder exists before proceeding
=Shows the current branch, last 5 commits, and count of uncommitted changes

Run:
chmod +x scripts/git_summary.sh   # only needed once

./scripts/git_summary.sh     # summarise the current directory

./scripts/git_summary.sh /path/to/your/repo     # summarise a specific repo

